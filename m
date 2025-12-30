From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavelib: init at 0-unstable-2025-12-12
Date: Tue, 30 Dec 2025 09:06:44 +0000
Message-ID: <444811.rc2652557838@nixpkgs.nixlore.dev>
In-Reply-To: <444811.rc2652181140@nixpkgs.nixlore.dev>
References: <444811@nixpkgs.nixlore.dev> <444811.rc2652181140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444811#discussion_r2652557838
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wavelib/package.nix b/pkgs/by-name/wa/wavelib/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "wavelib";
> +  version = "0-unstable-2025-09-21";

Thank you, this is fixed!
