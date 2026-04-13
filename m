From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 17:05:31 +0000
Message-ID: <509620.rc3074586286@nixpkgs.nixlore.dev>
In-Reply-To: <509620.rc3074503445@nixpkgs.nixlore.dev>
References: <509620@nixpkgs.nixlore.dev> <509620.rc3074503445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620#discussion_r3074586286
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshmc-unwrapped/package.nix b/pkgs/by-name/me/meshmc-unwrapped/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  pname = "meshmc-unwrapped";
> +  version = "7.0.1";
> +  snapshottag = "v202604131638";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Project-Tick/Project-Tick/releases/download/${finalAttrs.snapshottag}/meshmc-${finalAttrs.snapshottag}.tar.gz";
> +    hash = "sha256-YSrU0dx0ILMcKKP71pPfCUB0Z8IefIgEX21lb7sH6kw=";
> +  };

I cant make this because Root Project Tick repository is massive but meshmc tarball is so smaller and customized for build package managers
