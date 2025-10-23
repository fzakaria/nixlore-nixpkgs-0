From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] victoriametrics: 1.127.0 -> 1.128.0
Date: Thu, 23 Oct 2025 07:08:43 +0000
Message-ID: <454778.rc2454132745@nixpkgs.nixlore.dev>
In-Reply-To: <454778.patch.ba492b59a3c7@nixpkgs.nixlore.dev>
References: <454778@nixpkgs.nixlore.dev> <454778.patch.ba492b59a3c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454778#discussion_r2454132745
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victoriametrics/package.nix b/pkgs/by-name/vi/victoriametrics/package.nix
> @@ -60,7 +60,7 @@ buildGoModule (finalAttrs: {
>  
>      # Allow older go versions
>      substituteInPlace go.mod \
> -      --replace-fail "go 1.25.1" "go ${finalAttrs.passthru.go.version}"
> +      --replace-fail "go 1.25.3" "go ${finalAttrs.passthru.go.version}"

A generic sed replace for `^go.*$` or some better regex, should make it easier.
