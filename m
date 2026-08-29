From: "iJustLeyxo" <iJustLeyxo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 20:25:35 +0000
Message-ID: <557780.rc3887597539@nixpkgs.nixlore.dev>
In-Reply-To: <557780.rc3887589231@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev> <557780.rc3887589231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#discussion_r3887597539
X-GitHub-Login: iJustLeyxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/digilent-waveforms/package.nix b/pkgs/by-name/di/digilent-waveforms/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +let
> +  srcs = {
> +    amd64 = fetchurl {
> +      url = "https://files.digilent.com/Software/Waveforms/3.25.1/digilent.waveforms_3.25.1_amd64.deb";
> +      hash = "sha256-0peaq3JskgKkihxdKzFFMVExccC2L6Lyou3NKSAnJ9M=";
> +    };
> +
> +    arm64 = fetchurl {

So now it should finally be correct.
