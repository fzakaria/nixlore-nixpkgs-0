From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-ansi-hl: init at 0.4.0
Date: Sun, 04 Oct 2026 10:02:56 +0000
Message-ID: <485870.rc4177041134@nixpkgs.nixlore.dev>
In-Reply-To: <485870.rc4177017745@nixpkgs.nixlore.dev>
References: <485870@nixpkgs.nixlore.dev> <485870.rc4177017745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485870#discussion_r4177041134
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst-ansi-hl/package.nix b/pkgs/by-name/ty/typst-ansi-hl/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/frozolotl/typst-ansi-hl/releases/tag/v${finalAttrs.version}";
> +    description = "Highlights your Typst code using ANSI escape sequences";
> +    homepage = "https://github.com/frozolotl/typst-ansi-hl";
> +    license = lib.licenses.eupl12;
> +    mainProgram = "typst-ansi-hl";
> +    maintainers = with lib.maintainers; [ andrew15-5 ];
> +    platforms = lib.platforms.all; # Should work on most platforms.

Done.
