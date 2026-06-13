From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.silero-vad: init at 6.2.1
Date: Sat, 13 Jun 2026 17:53:41 +0000
Message-ID: <528868.rc3408353231@nixpkgs.nixlore.dev>
In-Reply-To: <528868.patch.5f5403c73b7b@nixpkgs.nixlore.dev>
References: <528868@nixpkgs.nixlore.dev> <528868.patch.5f5403c73b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528868#discussion_r3408353231
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/silero-vad/default.nix b/pkgs/development/python-modules/silero-vad/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  hatchling,
> +  packaging,
> +  torch,
> +  torchaudio,
> +}:
> +buildPythonPackage rec {

`(finalAttrs: {` are common for new packages.
