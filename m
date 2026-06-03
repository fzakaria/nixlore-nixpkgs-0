From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: switch to nodejs-slim
Date: Wed, 03 Jun 2026 10:03:56 +0000
Message-ID: <514575.rc3347569726@nixpkgs.nixlore.dev>
In-Reply-To: <514575.rc3347296302@nixpkgs.nixlore.dev>
References: <514575@nixpkgs.nixlore.dev> <514575.rc3347296302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514575#discussion_r3347569726
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
> @@ -61,7 +63,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    nativeBuildInputs = [
>      customPython
> -    nodejs_24
> +    nodejs-slim_24
> +    nodejs-slim_24.npm
>      pnpmConfigHook

Sounds reasonable
