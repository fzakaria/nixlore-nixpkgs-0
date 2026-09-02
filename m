From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 06:51:11 +0000
Message-ID: <558890.rc3911491757@nixpkgs.nixlore.dev>
In-Reply-To: <558890.r5086497605@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.r5086497605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3911491757
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typescript/package.nix b/pkgs/by-name/ty/typescript/package.nix
> @@ -1,40 +1,81 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "microsoft";
> -    repo = "TypeScript";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-OVsvlHtYZhoCtTxdZO6mhVPpIICWEt1Q92Jqrf95jyM=";
> +    repo = "typescript";
> +    tag = "typescript/v${finalAttrs.version}";
> +    hash = "sha256-fRejdQSwaxSS2pjHrbJO2CQgZS5lWJmBNEM/TgbJTJ8=";

Is this the correct hash? This code seems simply copied from typescript-go package, however upstream added `[v7.0.2](https://github.com/microsoft/TypeScript/tree/v7.0.2)` tag with different revision. 2bd066d87f5bafd315be9f40889d0a60b9e58e0b => 1e4744d68260a7cb91b62b12edc3f6a2187faaf1
