From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termusic: build with libopus
Date: Sun, 11 Jan 2026 09:40:40 +0000
Message-ID: <462446.rc2679386640@nixpkgs.nixlore.dev>
In-Reply-To: <462446.patch.570c3b358298@nixpkgs.nixlore.dev>
References: <462446@nixpkgs.nixlore.dev> <462446.patch.570c3b358298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462446#discussion_r2679386640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termusic/package.nix b/pkgs/by-name/te/termusic/package.nix
> @@ -45,13 +53,19 @@ rustPlatform.buildRustPackage rec {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      alsa-lib
> +  ]
> +  ++ lib.optionals withOpus [
> +    libopus

```suggestion
    libopus
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    alsa-lib
```
