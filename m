From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wpa_supplicant: harden and run as unprivileged user
Date: Tue, 03 Feb 2026 17:08:25 +0000
Message-ID: <427528.c3842553512@nixpkgs.nixlore.dev>
In-Reply-To: <427528@nixpkgs.nixlore.dev>
References: <427528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427528#issuecomment-3842553512
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you are asking for, is running a service that talks to potentially untrusted input with complete root permissions, so every exploit would be fatal.

As we did for ages and upstream still recommends, as illustrated by the fact that we need an in-tree patch to even support running unprivileged. A patch that afaik hasn't even been proposed to upstream. 

>  I understand that migrating of that can be painful but we need to start somewhere and try to move in the right direction and for that we need feedback

Yes, and that "somewhere" is a feature-flag, not a forced breakage of user setup.s
