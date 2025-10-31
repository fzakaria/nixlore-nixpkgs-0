From: "szympajka" <szympajka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy: init at 1.68.0
Date: Fri, 31 Oct 2025 11:16:52 +0000
Message-ID: <455938.rc2481083705@nixpkgs.nixlore.dev>
In-Reply-To: <455938.rc2480821363@nixpkgs.nixlore.dev>
References: <455938@nixpkgs.nixlore.dev> <455938.rc2480821363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455938#discussion_r2481083705
X-GitHub-Login: szympajka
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

Hey @qzylinra! So I addressed your suggestion to write update script following [koreader example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ko/koreader/package.nix) and `src_repo` is used by the update script, to fetch available releases 👍
