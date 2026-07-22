From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textext: fix GUI library (GTK3) detection
Date: Wed, 22 Jul 2026 11:21:01 +0000
Message-ID: <544320.r4753806485@nixpkgs.nixlore.dev>
In-Reply-To: <544320@nixpkgs.nixlore.dev>
References: <544320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544320#pullrequestreview-4753806485
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested, indeed seems to fix it, great!

I see a rather ugly `PyGIDeprecationWarning` about `GLib.unix_signal_add_full` (telling us to use `GLib.signal_add_full` instead), but that's for another PR

Reviewed-by: raboof <raboof@users.noreply.github.com>
