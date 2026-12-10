From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lvm2: `pvmove` fails to run because it doesn't load `dm-mirror`
Date: Thu, 10 Dec 2026 08:37:08 +0000
Message-ID: <599769.c7580193088@nixpkgs.nixlore.dev>
In-Reply-To: <599769@nixpkgs.nixlore.dev>
References: <599769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599769#issuecomment-7580193088
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that this isn't great UX, but IMO this is an upstream issue and nothing we should patch in nixpkgs.

The same thing happens for any other lvm command, e.g. something as simple as `vgchange --activate y`, if any LV in the VG requires a dm target for which the kernel module is not loaded.
