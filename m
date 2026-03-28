From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy: support old CPUs for 2.4.0+
Date: Sat, 28 Mar 2026 22:07:47 +0000
Message-ID: <504426.rc3005387527@nixpkgs.nixlore.dev>
In-Reply-To: <504426.rc3005378589@nixpkgs.nixlore.dev>
References: <504426@nixpkgs.nixlore.dev> <504426.rc3005378589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504426#discussion_r3005387527
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -63,6 +63,10 @@ buildPythonPackage (finalAttrs: {
>        --replace-fail '/bin/true' '${lib.getExe' coreutils "true"}'
>    '';
>  
> +  mesonFlags = [

I'll add the comment.

I originally looked around `hostPlatform` and other options to see if we could see that, but I don't see anything. Are you aware of how to access info like that?
