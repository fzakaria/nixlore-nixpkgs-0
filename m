From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Thu, 30 Jul 2026 19:48:55 +0000
Message-ID: <546545.rc3685778146@nixpkgs.nixlore.dev>
In-Reply-To: <546545.r4822671124@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev> <546545.r4822671124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#discussion_r3685778146
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bohay/package.nix b/pkgs/by-name/bo/bohay/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  stdenv,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "bohay";
> +  version = "0.9.5";
> +
> +  # Required for new by-name packages (nixpkgs-vet NPV-166).

```suggestion
```
correct, so you don't have to call it out manually here
