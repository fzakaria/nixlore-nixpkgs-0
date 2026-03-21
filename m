From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zmk-cli: init at 0.5.0
Date: Sat, 21 Mar 2026 13:05:18 +0000
Message-ID: <501939.rc2969566487@nixpkgs.nixlore.dev>
In-Reply-To: <501939.patch.7e305c5e6ab2@nixpkgs.nixlore.dev>
References: <501939@nixpkgs.nixlore.dev> <501939.patch.7e305c5e6ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501939#discussion_r2969566487
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zm/zmk-cli/package.nix b/pkgs/by-name/zm/zmk-cli/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  meta = {
> +    mainProgram = "zmk";
> +    description = "Command line tool for ZMK Firmware";
> +    homepage = "https://zmk.dev/docs/zmk-cli";
> +    changelog = "https://github.com/zmkfirmware/zmk-cli/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.progrm_jarvis ];
> +    platforms = lib.platforms.unix ++ lib.platforms.windows;

Docs [reference][1] all 3 major OSes as supported, thus reflecting it here.

Yet I only have Linux machine to test it.

[1]: https://zmk.dev/docs/user-setup
