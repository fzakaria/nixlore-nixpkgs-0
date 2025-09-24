From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Wed, 24 Sep 2025 15:29:27 +0000
Message-ID: <445078.rc2376184894@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.ae49f7f97644@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.ae49f7f97644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2376184894
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12184,12 +12184,6 @@ with pkgs;
>  
>    meshlab = callPackage ../by-name/me/meshlab/package.nix {
>      stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_18.stdenv else stdenv;

@yzx9: maybe we can remove that too, right ? And move meshlab to pkgs/by-name ?
