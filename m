From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miru: init at 0.5.0
Date: Wed, 19 Aug 2026 17:42:27 +0000
Message-ID: <546705.rc3815356335@nixpkgs.nixlore.dev>
In-Reply-To: <546705.patch.472506b846ce@nixpkgs.nixlore.dev>
References: <546705@nixpkgs.nixlore.dev> <546705.patch.472506b846ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546705#discussion_r3815356335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miru/package.nix b/pkgs/by-name/mi/miru/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  wayland-protocols,
> +  libffi,
> +  libGL,
> +  nix-update-script,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +

```suggestion
```
