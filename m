From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: 0.3.0-beta.1 -> 0.4.0-beta.1, matrix-hookshot: 7.0.0 -> 7.1.0
Date: Mon, 08 Sep 2025 11:28:12 +0000
Message-ID: <440406.rc2329959334@nixpkgs.nixlore.dev>
In-Reply-To: <440406.patch.2a8ca4b1f99c@nixpkgs.nixlore.dev>
References: <440406@nixpkgs.nixlore.dev> <440406.patch.2a8ca4b1f99c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440406#discussion_r2329959334
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix b/pkgs/by-name/ma/matrix-sdk-crypto-nodejs/package.nix
> @@ -12,18 +12,18 @@
> [...]
> +  version = "0.4.0-beta.1";
>  
>    src = fetchFromGitHub {
>      owner = "matrix-org";
>      repo = "matrix-rust-sdk-crypto-nodejs";
> -    rev = "f74a37e9c8f5af005119464a3501346b8c22695f";
> -    hash = "sha256-QHKFD9PPUXMb78GjSabk3vWnd5DIhTjtBZL8e/Tuw0g=";
> +    rev = "v0.4.0-beta.1";

We usually do `v${version}` (or the `finalAttrs` equivalent) for this.
