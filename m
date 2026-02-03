From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] direwolf: fix dependency stuff
Date: Tue, 03 Feb 2026 00:33:53 +0000
Message-ID: <484861.rc2756591707@nixpkgs.nixlore.dev>
In-Reply-To: <484861.rc2756522676@nixpkgs.nixlore.dev>
References: <484861@nixpkgs.nixlore.dev> <484861.rc2756522676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484861#discussion_r2756591707
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/direwolf/package.nix b/pkgs/by-name/di/direwolf/package.nix
> @@ -32,26 +39,32 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      python3
> -      perl
> -      espeak
> -    ];
> +  buildInputs = [
> +    hidapi
> +    libusb1
> +    portaudio

For the BSDs too IIUC. But my understanding is that it also works on linux, and if it isn't used it won't get linked anyway.
