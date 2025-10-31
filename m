From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Fri, 31 Oct 2025 11:21:48 +0000
Message-ID: <455938.rc2481094606@nixpkgs.nixlore.dev>
In-Reply-To: <455938.rc2480821363@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev> <455938.rc2480821363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2481094606
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy/package.nix b/pkgs/by-name/sm/smithy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  unzip,
> +  versionCheckHook,
> +  writeScript,
> +}:
> +let
> +  version = "1.63.0";
> +
> +  src_repo = fetchFromGitHub {

This is not needed.
