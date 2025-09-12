From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiomatch: init at 0.2.2
Date: Fri, 12 Sep 2025 08:54:41 +0000
Message-ID: <442049.rc2343505619@nixpkgs.nixlore.dev>
In-Reply-To: <442049.rc2342574352@nixpkgs.nixlore.dev>
References: <442049@nixpkgs.nixlore.dev> <442049.rc2342574352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442049#discussion_r2343505619
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiomatch/package.nix b/pkgs/by-name/au/audiomatch/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  fetchurl,
> +  python313Packages
> +}:
> +python313Packages.buildPythonPackage {
> +  version = "0.2.2";
> +  pname = "audiomatch";
> +  format = "wheel";
> +  dependencies = [ chromaprint ];

The python313Packages.chromaprint is a different library from chromaprint, it's for color output in the terminal, not for audio fingerprinting

I have tested the binary, and it seems to work just fine without explicitly specifying m2r/m2r2 as a dependency
