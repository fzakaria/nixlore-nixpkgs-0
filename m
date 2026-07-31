From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: add cairo support
Date: Fri, 31 Jul 2026 19:50:30 +0000
Message-ID: <547846.rc3692996138@nixpkgs.nixlore.dev>
In-Reply-To: <547846.patch.274a0a236163@nixpkgs.nixlore.dev>
References: <547846@nixpkgs.nixlore.dev> <547846.patch.274a0a236163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547846#discussion_r3692996138
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -54,6 +54,7 @@
>    withBs2b ? withFullDeps, # bs2b DSP library
>    withBzlib ? withHeadlessDeps,
>    withCaca ? withFullDeps, # Textual display (ASCII art)
> +  withCairo ? withFullDeps, # darwing via vgs

(drive-by nit)
```suggestion
  withCairo ? withFullDeps, # drawing via vgs
```
