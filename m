From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-sync-rs: init at 0.3.1
Date: Sat, 16 Aug 2025 10:27:32 +0000
Message-ID: <434160.rc2280349018@nixpkgs.nixlore.dev>
In-Reply-To: <434160.patch.328e52be296e@nixpkgs.nixlore.dev>
References: <434160@nixpkgs.nixlore.dev> <434160.patch.328e52be296e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434160#discussion_r2280349018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-sync-rs/package.nix b/pkgs/by-name/gi/git-sync-rs/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  fetchFromGitHub,
> +  pkg-config,
> +  openssl,
> +  git,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
