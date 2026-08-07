From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/trivial-builders: convert comments to doc-comments
Date: Fri, 07 Aug 2026 18:51:01 +0000
Message-ID: <550228.rc3738064383@nixpkgs.nixlore.dev>
In-Reply-To: <550228.patch.361c7e367edd@nixpkgs.nixlore.dev>
References: <550228@nixpkgs.nixlore.dev> <550228.patch.361c7e367edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550228#discussion_r3738064383
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -603,8 +603,7 @@ rec {
>        };
>    };
>  
> -  # TODO: move linkFarm docs to the Nixpkgs manual

Is it worth calling out in the commit message, that these counter-productive TODO items were removed? Otherwise one might wonder if they were removed by mistake or if they should've been removed separately.
