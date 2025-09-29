From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.34.0 -> 1.35.0
Date: Mon, 29 Sep 2025 21:41:59 +0000
Message-ID: <447311.rc2389334985@nixpkgs.nixlore.dev>
In-Reply-To: <447311.patch.cc9e523ec1c6@nixpkgs.nixlore.dev>
References: <447311@nixpkgs.nixlore.dev> <447311.patch.cc9e523ec1c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447311#discussion_r2389334985
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
> @@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
>    postPatch = ''
>      # Allow older go versions
>      substituteInPlace go.mod \
> -      --replace-fail "go 1.25.0" "go ${finalAttrs.passthru.go.version}"
> +      --replace-fail "go 1.25.1" "go ${finalAttrs.passthru.go.version}"
>  
>      substituteInPlace vendor/modules.txt \
>        --replace-fail "go 1.25.0" "go ${finalAttrs.passthru.go.version}"

fyi, that has not been updated by upstream
