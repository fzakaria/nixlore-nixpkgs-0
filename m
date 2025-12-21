From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove remaining 'with [a-zA-Z]*lib;' from pkgs
Date: Sun, 21 Dec 2025 20:05:52 +0000
Message-ID: <473062.rc2638073843@nixpkgs.nixlore.dev>
In-Reply-To: <473062.rc2638058194@nixpkgs.nixlore.dev>
References: <473062@nixpkgs.nixlore.dev> <473062.rc2638058194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473062#discussion_r2638073843
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/ElmExtraction/default.nix b/pkgs/development/coq-modules/ElmExtraction/default.nix
> @@ -25,14 +24,13 @@ mkCoqDerivation {
>          inherit out;
>        };
>      in
> -    with versions;
> -    switch
> +    lib.switch

Nevermind, I think it's not the same lib (it's defined in `pkgs/build-support/rocq/extra-lib-common.nix`).
