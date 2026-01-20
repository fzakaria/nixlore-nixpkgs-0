From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] android-image-kitchen: init at 0-unstable-2025-10-17
Date: Tue, 20 Jan 2026 07:24:06 +0000
Message-ID: <449137.rc2707082995@nixpkgs.nixlore.dev>
In-Reply-To: <449137.rc2646177344@nixpkgs.nixlore.dev>
References: <449137@nixpkgs.nixlore.dev> <449137.rc2646177344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449137#discussion_r2707082995
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sony-dump/package.nix b/pkgs/by-name/so/sony-dump/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +}:
> +let
> +  zlib = fetchFromGitHub {
> +    name = "zlib-1.2.11";
> +    owner = "madler";
> +    repo = "zlib";
> +    tag = "v1.2.11";
> +    hash = "sha256-j5b6aki1ztrzfCqu8y729sPar8GpyQWIrajdzpJC+ww=";

That seems to work as well. Thanks.
