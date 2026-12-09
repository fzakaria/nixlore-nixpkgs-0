From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 2026.10 -> 2026.10.1
Date: Wed, 09 Dec 2026 13:51:20 +0000
Message-ID: <599786.rc4857509213@nixpkgs.nixlore.dev>
In-Reply-To: <599786.rc4855708831@nixpkgs.nixlore.dev>
References: <599786@nixpkgs.nixlore.dev> <599786.rc4855708831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599786#discussion_r4857509213
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
> @@ -49,6 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    buildInputs = [
>      openssl

Good catch, fixed it.
