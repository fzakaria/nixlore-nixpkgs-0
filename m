From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-cling: mark as working on darwin
Date: Sat, 27 Sep 2025 01:05:59 +0000
Message-ID: <444550.rc2383735206@nixpkgs.nixlore.dev>
In-Reply-To: <444550.rc2382200435@nixpkgs.nixlore.dev>
References: <444550@nixpkgs.nixlore.dev> <444550.rc2382200435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444550#discussion_r2383735206
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
> @@ -103,7 +103,7 @@ clangStdenv.mkDerivation rec {
>      mainProgram = "xcpp";
>      homepage = "https://github.com/jupyter-xeus/xeus-cling";
>      maintainers = with lib.maintainers; [ thomasjm ];
> -    platforms = lib.platforms.unix;
> +    platforms = lib.platforms.unix ++ lib.platforms.darwin;

Fixed
