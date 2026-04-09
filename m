From: "SamuelBozeman" <SamuelBozeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordreaper: init at 2.3.1
Date: Thu, 09 Apr 2026 02:05:46 +0000
Message-ID: <507653.rc3055116108@nixpkgs.nixlore.dev>
In-Reply-To: <507653.rc3049664960@nixpkgs.nixlore.dev>
References: <507653@nixpkgs.nixlore.dev> <507653.rc3049664960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507653#discussion_r3055116108
X-GitHub-Login: SamuelBozeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordreaper/package.nix b/pkgs/by-name/wo/wordreaper/package.nix
> @@ -0,0 +1,47 @@
> +{
> +  lib,
> +  python3Packages,
> +  fetchFromGitHub,
> +}:
> +
> +python3Packages.buildPythonPackage rec {

Done, switched to finalAttrs in 56c0ca3.
