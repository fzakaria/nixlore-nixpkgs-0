From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 10:19:08 +0000
Message-ID: <468921.rc2597974387@nixpkgs.nixlore.dev>
In-Reply-To: <468921.patch.d524daa097fa@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.patch.d524daa097fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2597974387
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -30,12 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
> +    libgcrypt

https://github.com/ntfsprogs-plus/ntfsprogs-plus/blob/9cd989100e33623b0acd44c2edc14b6c8c89229b/configure.ac#L215
https://github.com/ntfsprogs-plus/ntfsprogs-plus/blob/9cd989100e33623b0acd44c2edc14b6c8c89229b/.github/workflows/c-cpp.yml#L22

Why is this in `nativeBuildInputs`?
