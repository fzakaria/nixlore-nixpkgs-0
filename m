From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docstrfmt: 1.11.0 -> 2.0.2
Date: Thu, 02 Apr 2026 17:34:52 +0000
Message-ID: <505862.rc3029390178@nixpkgs.nixlore.dev>
In-Reply-To: <505862.patch.633f9c7ece87@nixpkgs.nixlore.dev>
References: <505862@nixpkgs.nixlore.dev> <505862.patch.633f9c7ece87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505862#discussion_r3029390178
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docstrfmt/package.nix b/pkgs/by-name/do/docstrfmt/package.nix
> @@ -6,29 +6,41 @@
> [...]
>  
>    build-system = [
>      python3.pkgs.flit-core
>    ];
>  
> +  pythonRelaxDeps = [
> +    "coverage"
> +    "types-docutils"

Should be discussed upstream, see pushed commits.
