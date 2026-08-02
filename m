From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpmml-evaluator: fix build
Date: Sun, 02 Aug 2026 15:35:16 +0000
Message-ID: <548390.rc3699540258@nixpkgs.nixlore.dev>
In-Reply-To: <548390.patch.73c8af72fa0e@nixpkgs.nixlore.dev>
References: <548390@nixpkgs.nixlore.dev> <548390.patch.73c8af72fa0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548390#discussion_r3699540258
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jp/jpmml-evaluator/package.nix b/pkgs/by-name/jp/jpmml-evaluator/package.nix
> @@ -35,22 +49,22 @@ maven.buildMavenPackage {
> [...]
>      description = "Java Evaluator API for PMML";
>      homepage = "https://github.com/jpmml/jpmml-evaluator";
> -    changelog = "https://github.com/jpmml/jpmml-evaluator/releases/tag/${version}";
> -    license = lib.licenses.agpl3Only;
> -    maintainers = [ lib.maintainers.b-rodrigues ];
> +    changelog = "https://github.com/jpmml/jpmml-evaluator/releases/tag/${finalAttrs.version}";
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ b-rodrigues ];

I think nested `with;`s are discouraged
