From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alcom: enable darwin build
Date: Wed, 28 Oct 2026 00:40:06 +0000
Message-ID: <579048.rc4395762747@nixpkgs.nixlore.dev>
In-Reply-To: <579048.patch.86bf76578e2e@nixpkgs.nixlore.dev>
References: <579048@nixpkgs.nixlore.dev> <579048.patch.86bf76578e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579048#discussion_r4395762747
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
> @@ -32,10 +32,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      cargo-about
>      cargo-tauri.hook
> +    makeBinaryWrapper

hmm, do we actually use this on linux? is it implicitly used by some other hook? i don't see us using it in any of our phases, not sure if it's just leftover..
