From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslesscut: init at 3.68.0
Date: Thu, 14 May 2026 16:00:19 +0000
Message-ID: <519226.rc3242618214@nixpkgs.nixlore.dev>
In-Reply-To: <519226.rc3237410315@nixpkgs.nixlore.dev>
References: <519226@nixpkgs.nixlore.dev> <519226.rc3237410315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519226#discussion_r3242618214
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  stdenv,
> +  yarn-berry_4,
> +  nodejs_24,
> +  electron_39,
> +  makeWrapper,
> +  ffmpeg-headless,

Tagging `ffmpeg` maintainers for input:
@Atemu
@jopejoe1
@emilazy
