From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixel2svg: fix build, modernise, move to by-name
Date: Mon, 09 Feb 2026 21:48:02 +0000
Message-ID: <487923.rc2784686117@nixpkgs.nixlore.dev>
In-Reply-To: <487923.rc2784456768@nixpkgs.nixlore.dev>
References: <487923@nixpkgs.nixlore.dev> <487923.rc2784456768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487923#discussion_r2784686117
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pixel2svg/package.nix b/pkgs/by-name/pi/pixel2svg/package.nix

When using `buildPython*`, the `installCheckPhase` is mapped to `checkPhase`. Hence, IIRC, we should exclusively make use of `nativeCheckInputs`.
