From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packetry: 0.4.0 -> 0.5.0
Date: Sun, 12 Jul 2026 14:36:39 +0000
Message-ID: <539951.rc3566495891@nixpkgs.nixlore.dev>
In-Reply-To: <539951.patch.618ccd102fff@nixpkgs.nixlore.dev>
References: <539951@nixpkgs.nixlore.dev> <539951.patch.618ccd102fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539951#discussion_r3566495891
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packetry/package.nix b/pkgs/by-name/pa/packetry/package.nix
> @@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    # Disable test_replay tests as they need a gui
>    preCheck = ''
> -    sed -i 's:#\[test\]:#[test] #[ignore]:' src/test_replay.rs
> +    sed -i 's:#\[test\]:#[test] #[ignore]:' src/ui/test_replay.rs

while at it, can you migrate this to `substituteInPlace`?
