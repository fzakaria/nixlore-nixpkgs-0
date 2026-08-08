From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lulu: 4.3.1 -> 4.5.1 and added metadata
Date: Sat, 08 Aug 2026 21:22:00 +0000
Message-ID: <550158.rc3741677859@nixpkgs.nixlore.dev>
In-Reply-To: <550158.patch.9dec1311864d@nixpkgs.nixlore.dev>
References: <550158@nixpkgs.nixlore.dev> <550158.patch.9dec1311864d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550158#discussion_r3741677859
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lulu/package.nix b/pkgs/by-name/lu/lulu/package.nix
> @@ -41,12 +41,32 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      LuLu is a free, open-source firewall that blocks unknown outgoing
> +      connections, protecting your privacy and your Mac.
> +    '';
>      homepage = "https://objective-see.org/products/lulu.html";
> +    downloadPage = "https://objective-see.org/products/lulu.html";
>      changelog = "https://github.com/objective-see/LuLu/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.gpl3Plus;
> -    mainProgram = "LuLu";

why remove mainProgram?
