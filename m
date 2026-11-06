From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.44.21 -> 1.46.1
Date: Fri, 06 Nov 2026 13:30:50 +0000
Message-ID: <576559.rc4492924079@nixpkgs.nixlore.dev>
In-Reply-To: <576559.patch.8773b848e345@nixpkgs.nixlore.dev>
References: <576559@nixpkgs.nixlore.dev> <576559.patch.8773b848e345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576559#discussion_r4492924079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
> @@ -2,92 +2,88 @@
> [...]
> -    };
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "awscli";
> +  version = "1.46.1";
> +  pyproject = true;
>  
> -    pythonRelaxDeps = [
> -      # botocore must not be relaxed

I think we should keep those two comments
