From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 10:26:20 +0000
Message-ID: <468921.rc2598003453@nixpkgs.nixlore.dev>
In-Reply-To: <468921.rc2597974387@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.rc2597974387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2598003453
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -30,12 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
>    nativeBuildInputs = [
>      autoreconfHook
>      pkg-config
> +    libgcrypt

Configure will not succeed without this. I think this might be some leftover from ntfs-3g.
