From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: fix superflous use of pname
Date: Sun, 07 Sep 2025 15:42:33 +0000
Message-ID: <440953.rc2328736182@nixpkgs.nixlore.dev>
In-Reply-To: <440953.patch.24d0cbf5eeeb@nixpkgs.nixlore.dev>
References: <440953@nixpkgs.nixlore.dev> <440953.patch.24d0cbf5eeeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440953#discussion_r2328736182
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tela-circle-icon-theme/package.nix b/pkgs/by-name/te/tela-circle-icon-theme/package.nix
> @@ -38,12 +38,12 @@ lib.checkListOfEnum "${pname}: color variants"
>  
>    stdenvNoCC.mkDerivation
>    rec {
> -    inherit pname;

Probably should also be removed from the `let in` above
