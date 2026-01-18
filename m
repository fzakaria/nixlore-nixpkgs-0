From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chess-tui: 2.0.0 -> 2.3.0
Date: Sun, 18 Jan 2026 19:57:22 +0000
Message-ID: <481227.rc2702683139@nixpkgs.nixlore.dev>
In-Reply-To: <481227.patch.74b4fca5b2ae@nixpkgs.nixlore.dev>
References: <481227@nixpkgs.nixlore.dev> <481227.patch.74b4fca5b2ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481227#discussion_r2702683139
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chess-tui/package.nix b/pkgs/by-name/ch/chess-tui/package.nix
> @@ -1,31 +1,41 @@
>  {
> +  stdenv,
>    lib,
>    fetchFromGitHub,
>    rustPlatform,
>    openssl,
>    pkg-config,
> +  alsa-lib,

```suggestion
  fetchFromGitHub,
  nix-update-script,
  rustPlatform,
  alsa-lib,
  openssl,
  pkg-config,
```
