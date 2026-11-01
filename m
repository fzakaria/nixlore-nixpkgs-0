From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:11:00 +0000
Message-ID: <581583.rc4437158709@nixpkgs.nixlore.dev>
In-Reply-To: <581583.rc4436765780@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev> <581583.rc4436765780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#discussion_r4437158709
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inav-blackbox-tools/package.nix b/pkgs/by-name/in/inav-blackbox-tools/package.nix
> @@ -50,6 +50,5 @@ stdenv.mkDerivation (finalAttrs: {
>      license = lib.licenses.gpl3Only;
>      maintainers = [ ];
>      platforms = lib.platforms.all;
> -    broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/inav-blackbox-tools.x86_64-darwin

I don't think this can be directly reverted because the original commit 6eab9e04f45ecf9239da6ae80d985330c7fa38cf was changed by e0464e47880a69896f0fb1810f00e0de469f770a
