From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rex-terminal, rex-server, rex-terminfo: init
Date: Fri, 04 Dec 2026 17:26:16 +0000
Message-ID: <597185.rc4803299698@nixpkgs.nixlore.dev>
In-Reply-To: <597185.rc4803264550@nixpkgs.nixlore.dev>
References: <597185@nixpkgs.nixlore.dev> <597185.rc4803264550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597185#discussion_r4803299698
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/rex-terminal/package.nix b/pkgs/by-name/re/rex-terminal/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  meta = {
> +    description = "Native terminal emulator and multiplexer client for macOS";
> +    homepage = "https://www.superlogical.com/rex";
> +    changelog = "${finalAttrs.meta.homepage}/changelog";
> +    license = lib.licenses.unfree;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ _4evy ];
> +    platforms = [ "aarch64-darwin" ];

I'm so used to `lib.platforms.darwin ` being `[ "x86_64-darwin" "aarch64-darwin" ]`, that I forgot that now it's `[ "aarch64-darwin" ]`
