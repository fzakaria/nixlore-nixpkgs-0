From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beets-filetote: remove unneeded check inputs
Date: Sat, 18 Jul 2026 10:58:57 +0000
Message-ID: <543082.rc3608218396@nixpkgs.nixlore.dev>
In-Reply-To: <543082.patch.083d79ca3430@nixpkgs.nixlore.dev>
References: <543082@nixpkgs.nixlore.dev> <543082.patch.083d79ca3430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543082#discussion_r3608218396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets-filetote/default.nix b/pkgs/development/python-modules/beets-filetote/default.nix
> @@ -50,10 +50,6 @@ buildPythonPackage (finalAttrs: {
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> -    beets-audible

Please clean up the inputs
