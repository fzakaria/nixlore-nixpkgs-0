From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: get supported systems from the target branch
Date: Fri, 27 Feb 2026 22:06:27 +0000
Message-ID: <493997.rc2866409543@nixpkgs.nixlore.dev>
In-Reply-To: <493997.r3869311702@nixpkgs.nixlore.dev>
References: <493997@nixpkgs.nixlore.dev> <493997.r3869311702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493997#discussion_r2866409543
X-GitHub-Login: mdaniels5757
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

```suggestion
    builtins.readFile ../../pkgs/top-level/release-supported-systems.json
```
