From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmind: 25.07.03033-202507241842 -> 26.01.03145-202510170359
Date: Sun, 14 Dec 2025 18:04:23 +0000
Message-ID: <456180.rc2617370626@nixpkgs.nixlore.dev>
In-Reply-To: <456180.rc2617365776@nixpkgs.nixlore.dev>
References: <456180@nixpkgs.nixlore.dev> <456180.rc2617365776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456180#discussion_r2617370626
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
>      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
>      mainProgram = "xmind";
>      license = lib.licenses.unfree;
> -    platforms = lib.platforms.linux;
> +    platforms = [ "x86_64-linux" ];

It only supports x64 from the start, made a mistake before.
