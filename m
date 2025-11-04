From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] protonvpn-gui: 4.9.7 -> 4.12.0
Date: Tue, 04 Nov 2025 21:05:34 +0000
Message-ID: <456599.rc2492045586@nixpkgs.nixlore.dev>
In-Reply-To: <456599.rc2487768559@nixpkgs.nixlore.dev>
References: <456599@nixpkgs.nixlore.dev> <456599.rc2487768559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456599#discussion_r2492045586
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-local-agent/default.nix b/pkgs/development/python-modules/proton-vpn-local-agent/default.nix
> @@ -28,14 +29,15 @@ buildPythonPackage rec {
> [...]
>    };
>  
>    sourceRoot = "${src.name}/python-proton-vpn-local-agent";
>  
>    cargoBuildType = "release";
>    nativeBuildInputs = [
>      cargo
> +    pypaInstallHook

From what I can tell, not if pyproject is false.
