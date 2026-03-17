From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiwix-apple: init at 3.13.0
Date: Tue, 17 Mar 2026 18:37:23 +0000
Message-ID: <500784.rc2948809098@nixpkgs.nixlore.dev>
In-Reply-To: <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
References: <500784@nixpkgs.nixlore.dev> <500784.patch.dc943556f246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500784#discussion_r2948809098
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kiwix-apple/package.nix b/pkgs/by-name/ki/kiwix-apple/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = {
> +    description = "Offline reader for Web content";
> +    mainProgram = "kiwix";
> +    platforms = lib.platforms.darwin;
> +    homepage = "https://get.kiwix.org/en/solutions/applications/";
> +    downloadPage = "https://get.kiwix.org/en/solutions/applications/kiwix-reader/";
> +    changelog = "https://github.com/kiwix/kiwix-apple/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;

I'm not 100% sure about the license here: the upstream repo mentions GPLv3+ in the README file and in the source files, but the actual LICENSE file is LGPLv3. I've opened an issue upstream to clarify, but I would imagine that GPLv3+ is the intention.
