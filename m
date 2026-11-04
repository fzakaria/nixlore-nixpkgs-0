From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratex: init at 0.1.16
Date: Wed, 04 Nov 2026 05:43:06 +0000
Message-ID: <582855.rc4464055914@nixpkgs.nixlore.dev>
In-Reply-To: <582855.patch.0ff7c6fa1eef@nixpkgs.nixlore.dev>
References: <582855@nixpkgs.nixlore.dev> <582855.patch.0ff7c6fa1eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582855#discussion_r4464055914
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratex/package.nix b/pkgs/by-name/ra/ratex/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ratex";
> +  # Upstream has not yet shipped a tag since adding Cargo.lock to its src.
> +  version = "0.1.15-unstable-2026-10-31";

```suggestion
  version = "0.1.15-unstable-2026-10-31";
  
  __structuredAttrs = true;
```
