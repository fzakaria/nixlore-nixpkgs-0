From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Fri, 24 Apr 2026 17:41:26 +0000
Message-ID: <511803.rc3139384247@nixpkgs.nixlore.dev>
In-Reply-To: <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3139384247
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  makeWrapper,
> +  pkg-config,
> +  pam,
> +  wayland,
> +  libxkbcommon,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```

Use the `finalAttrs` pattern. Example package: https://github.com/NixOS/nixpkgs/blob/9a58c50333447cd4e55ef44c170822bbb0c25a2b/pkgs/by-name/nu/nushell/package.nix#L22
