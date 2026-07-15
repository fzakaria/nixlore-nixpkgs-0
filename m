From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: modernize
Date: Wed, 15 Jul 2026 22:48:33 +0000
Message-ID: <540637.rc3591266465@nixpkgs.nixlore.dev>
In-Reply-To: <540637.rc3591223760@nixpkgs.nixlore.dev>
References: <540637@nixpkgs.nixlore.dev> <540637.rc3591223760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540637#discussion_r3591266465
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/package.nix b/pkgs/by-name/ka/kalamine/package.nix
> @@ -1,26 +1,30 @@
> [...]
>  
> -python3.pkgs.buildPythonApplication (finalAttrs: {
> +python3Packages.buildPythonApplication (finalAttrs: {
>    pname = "kalamine";
>    version = "0.40";
>    pyproject = true;
>  
> +  __structuredAttrs = true;

this is the default in `buildPythonApplication`. so no need to explicitly set it here.
