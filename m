From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Fri, 22 Aug 2025 00:23:19 +0000
Message-ID: <435345.rc2292407657@nixpkgs.nixlore.dev>
In-Reply-To: <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.patch.55e3abc8692b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2292407657
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.24.nix b/pkgs/development/compilers/go/1.24.nix
> @@ -1,174 +1,28 @@
> [...]
> -  depsTargetTarget = lib.optional stdenv.targetPlatform.isMinGW targetPackages.threads.package;
> -
> -  postPatch = ''
> -    patchShebangs .
> -  '';
> -
> -  patches = [
> -    (replaceVars ./iana-etc-1.17.patch {

Needs to be added to generic.
