From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.signxml: 4.5.1 -> 5.1.0; fixes for pyhanko, python-pskc
Date: Fri, 21 Aug 2026 20:03:03 +0000
Message-ID: <547907.rc3833301702@nixpkgs.nixlore.dev>
In-Reply-To: <547907.patch.3e145147b5ce@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev> <547907.patch.3e145147b5ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907#discussion_r3833301702
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
> @@ -13,14 +13,14 @@
> [...]
>      owner = "XML-Security";
>      repo = "signxml";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-0DzHw7E2sAJE3O7io++zjsi07FbkBD24EjGDOVo8/9s=";
> +    hash = "sha256-SvM+wqlJd2n3gg1ROzWTuUvwSlOrMQIPDO39IyVNrRA=";
>    };
>  
>    build-system = [

I don't think we need pyopenssl as a dep anymore
