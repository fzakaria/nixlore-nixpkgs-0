From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Sat, 11 Oct 2025 21:08:54 +0000
Message-ID: <444217.rc2423133632@nixpkgs.nixlore.dev>
In-Reply-To: <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.patch.4822857ceea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2423133632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,216 @@
> [...]
> +    buildInputs = [
> +      fftwFloatStatic
> +      flintStatic
> +      blas # needed here because -lblas is added to RUSTFLAGS
> +    ];
> +    strictDeps = true;
> +
> +    # vendored from unageek/graphest#999 to update bindgen; replace with cargoHash once it is merged

```suggestion
    # vendored from https://github.com/unageek/graphest/pull/999 to update bindgen; replace with cargoHash once it is merged
```
