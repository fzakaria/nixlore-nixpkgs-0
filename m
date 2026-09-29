From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] macaulay2: various cleanups
Date: Tue, 29 Sep 2026 02:08:59 +0000
Message-ID: <568020.rc4128902992@nixpkgs.nixlore.dev>
In-Reply-To: <568020.rc4128874153@nixpkgs.nixlore.dev>
References: <568020@nixpkgs.nixlore.dev> <568020.rc4128874153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568020#discussion_r4128902992
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/m2/package.nix

I'm not sure that's going to happen- as I understand it, it's been discussed, but they're adamant about the package being called `M2`, but I guess this isn't a valid package name in (m)elpa (it would have to be `m2`), which is apparently non-negotiable. Again, this is just my understanding but I don't think it's happening soon.

I don't mind pushing for it in the meantime, but is it an option to add it for now, with the promise that I'll look out to get it added to one of those sources at some point in the future?
