From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: unable to resize logical volume with resizefs option
Date: Tue, 24 Feb 2026 15:06:11 +0000
Message-ID: <465633.c3952719951@nixpkgs.nixlore.dev>
In-Reply-To: <465633@nixpkgs.nixlore.dev>
References: <465633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465633#issuecomment-3952719951
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are there any other workaround except resize within non-nixos container?

Resize on nixos works just fine, it's just the `-r` option that's broken.
You can manually resize the filesystem after LV resize.

A fix is in staging and can be tracked here https://nixpk.gs/pr-tracker.html?pr=475280

If it has been confirmed to work, we can think about backporting to 25.11.
