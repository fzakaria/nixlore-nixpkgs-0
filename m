From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] treewide: use overlays to pass a custom stdenv to buildPythonPackage / bulidPythonApplication
Date: Sun, 04 Jan 2026 15:35:47 +0000
Message-ID: <476401.rc2659745154@nixpkgs.nixlore.dev>
In-Reply-To: <476401.rc2658805217@nixpkgs.nixlore.dev>
References: <476401@nixpkgs.nixlore.dev> <476401.rc2658805217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476401#discussion_r2659745154
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webmacs/default.nix b/pkgs/applications/networking/browsers/webmacs/default.nix
> @@ -8,8 +8,6 @@
>  }:
>  
>  mkDerivationWith python3Packages.buildPythonApplication rec {

done that too
