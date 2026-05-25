From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.vilfo-api-client: migrate to pyproject
Date: Mon, 25 May 2026 20:03:12 +0000
Message-ID: <524168.rc3299777258@nixpkgs.nixlore.dev>
In-Reply-To: <524168.patch.67c5d9ba351f@nixpkgs.nixlore.dev>
References: <524168@nixpkgs.nixlore.dev> <524168.patch.67c5d9ba351f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524168#discussion_r3299777258
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vilfo-api-client/default.nix b/pkgs/development/python-modules/vilfo-api-client/default.nix
> @@ -45,7 +48,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "Simple wrapper client for the Vilfo router API";
>      homepage = "https://github.com/ManneW/vilfo-api-client-python";
> +    changelog = "https://github.com/ManneW/vilfo-api-client-python/releases/tag/${finalAttrs.src.tag}";

This should be in its own commit
