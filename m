From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: 1.4.0 -> 1.6.0
Date: Tue, 25 Aug 2026 18:01:42 +0000
Message-ID: <550556.rc3855791861@nixpkgs.nixlore.dev>
In-Reply-To: <550556.patch.4c6df6729546@nixpkgs.nixlore.dev>
References: <550556@nixpkgs.nixlore.dev> <550556.patch.4c6df6729546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550556#discussion_r3855791861
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
> @@ -56,29 +49,24 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>          "$out/share/icons/hicolor/$resdir/apps/fastmail.png"
>      done
>  
> +    # The bundled sharp libraries need libstdc++, which electron neither links

not sure we need such a detailed comment, maybe in the commit message body?
