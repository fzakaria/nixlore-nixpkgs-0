From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ettercap: 0.8.4 release
Date: Tue, 21 Jul 2026 17:42:44 +0000
Message-ID: <492005.rc3624379006@nixpkgs.nixlore.dev>
In-Reply-To: <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
References: <492005@nixpkgs.nixlore.dev> <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492005#discussion_r3624379006
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
> @@ -86,6 +88,10 @@ stdenv.mkDerivation (finalAttrs: {
>      changelog = "https://github.com/Ettercap/ettercap/releases/tag/${finalAttrs.version}";
>      license = lib.licenses.gpl2Plus;
>      platforms = lib.platforms.unix;
> -    maintainers = with lib.maintainers; [ pSub ];
> +    mainProgram = "ettercap";

This line is added in af990ed1f0429083f54fd5e5501c8827608a2c1c, it probably should go into it's own commit.
