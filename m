From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: add jeyemwey; python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3,cmd2_3}: init
Date: Mon, 26 Oct 2026 14:42:22 +0000
Message-ID: <579111.rc4378579956@nixpkgs.nixlore.dev>
In-Reply-To: <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
References: <579111@nixpkgs.nixlore.dev> <579111.patch.a4f7678f4a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579111#discussion_r4378579956
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -63,6 +75,6 @@ buildPythonPackage {
>      description = "Python tool to program SIMs / USIMs / ISIMs";
>      homepage = "https://github.com/osmocom/pysim";
>      license = lib.licenses.gpl2;

Also, `gpl2Plus`
