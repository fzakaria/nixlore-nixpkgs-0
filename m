From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: get supported systems from the target branch
Date: Fri, 27 Feb 2026 22:26:56 +0000
Message-ID: <493997.rc2866476774@nixpkgs.nixlore.dev>
In-Reply-To: <493997.rc2866409543@nixpkgs.nixlore.dev>
References: <493997@nixpkgs.nixlore.dev> <493997.rc2866409543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493997#discussion_r2866476774
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/default.nix b/ci/eval/default.nix
> @@ -53,7 +52,9 @@ let
>        );
>      };
>  
> -  supportedSystems = builtins.fromJSON (builtins.readFile ../supportedSystems.json);
> +  supportedSystems = builtins.fromJSON (
> +    builtins.readFile ../../pkgs/top-level/release-susupported-systems.json

(same as https://github.com/NixOS/nixpkgs/pull/492103#discussion_r2854338111)
