From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: add shell completion
Date: Thu, 25 Dec 2025 07:09:03 +0000
Message-ID: <474019.rc2646651509@nixpkgs.nixlore.dev>
In-Reply-To: <474019.rc2646641897@nixpkgs.nixlore.dev>
References: <474019@nixpkgs.nixlore.dev> <474019.rc2646641897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474019#discussion_r2646651509
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -81,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
>  
>      makeWrapper ${lib.getExe jdk} $out/bin/pkl --add-flags "-jar $out/opt/pkl/jpkl.jar"
>  
> +    installShellCompletion --cmd pkl \

Thank you! I fixed.
