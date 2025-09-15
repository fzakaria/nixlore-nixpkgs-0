From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qwen-code-bin: init at 0.0.12
Date: Mon, 15 Sep 2025 10:45:36 +0000
Message-ID: <442843.rc2348591434@nixpkgs.nixlore.dev>
In-Reply-To: <442843.patch.8c8f0db754bf@nixpkgs.nixlore.dev>
References: <442843@nixpkgs.nixlore.dev> <442843.patch.8c8f0db754bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442843#discussion_r2348591434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code-bin/package.nix b/pkgs/by-name/qw/qwen-code-bin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  lib,
> +  nodejs,
> +  fetchurl,
> +  stdenvNoCC,
> +  makeWrapper,
> +}:
> +let
> +  owner = "QwenLM";

We don't need this variability
