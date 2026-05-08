From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarshal_0_17: fix repo, use finalAttrs, use __structuredAttrs
Date: Fri, 08 May 2026 00:48:52 +0000
Message-ID: <517812.rc3205536239@nixpkgs.nixlore.dev>
In-Reply-To: <517812.rc3205468780@nixpkgs.nixlore.dev>
References: <517812@nixpkgs.nixlore.dev> <517812.rc3205468780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517812#discussion_r3205536239
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarshal_0_17/package.nix b/pkgs/by-name/re/remarshal_0_17/package.nix
> @@ -30,15 +30,17 @@ let
> [...]
>    version = "0.17.1"; # last version with YAML 1.1 support, do not update
>    pyproject = true;
>  
> +  __structuredAttrs = true;
> +
>    src = fetchFromGitHub {
> -    owner = "dbohdan";
> +    owner = "rmarshal-project";

Hash did not change so rebuild still succeeded, nice catch
