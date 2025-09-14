From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cc-wrapper,bintools-wrapper}: drop pie hardening flag
Date: Sun, 14 Sep 2025 16:45:22 +0000
Message-ID: <442510.rc2347432265@nixpkgs.nixlore.dev>
In-Reply-To: <442510.patch.0b3b48fb5f64@nixpkgs.nixlore.dev>
References: <442510@nixpkgs.nixlore.dev> <442510.patch.0b3b48fb5f64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442510#discussion_r2347432265
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -55,24 +55,7 @@
>      "stackprotector"
>      "strictoverflow"
>      "zerocallusedregs"
> -  ]
> -  ++ lib.optional (
> -    with stdenvNoCC;
> -    lib.any (x: x) [
> -      # OpenBSD static linking requires PIE

Haven't done any OpenBSD testing, not clear to me what attrs I should be trying to test :sweat_smile:
