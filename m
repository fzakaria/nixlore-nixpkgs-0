From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] or-tools: 9.12 -> 9.14
Date: Wed, 12 Nov 2025 13:51:40 +0000
Message-ID: <458786.rc2518395304@nixpkgs.nixlore.dev>
In-Reply-To: <458786.rc2518373949@nixpkgs.nixlore.dev>
References: <458786@nixpkgs.nixlore.dev> <458786.rc2518373949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458786#discussion_r2518395304
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abseil-cpp_202505/package.nix b/pkgs/by-name/ab/abseil-cpp_202505/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = {
> +    description = "Open-source collection of C++ code designed to augment the C++ standard library";
> +    homepage = "https://abseil.io/";
> +    changelog = "https://github.com/abseil/abseil-cpp/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.GaetanLepage ];

Yes, this is a plain revert of the package that was already in nixpkgs.
