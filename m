From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 18:07:35 +0000
Message-ID: <581583.rc4436765780@nixpkgs.nixlore.dev>
In-Reply-To: <581583.patch.3b2ca9259fd3@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.patch.3b2ca9259fd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4436765780
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-blackbox-tools/package.nix b/pkgs/by-name/in/inav-blackbox-tools/package.nix
> @@ -50,6 +50,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl3Only;
>      maintainers = [ ];
>      platforms = lib.platforms.all;
> -    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/inav-blackbox-tools.x86_64-darwin

You know what to do
