From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Wed, 31 Dec 2025 05:51:43 +0000
Message-ID: <471934.rc2654850563@nixpkgs.nixlore.dev>
In-Reply-To: <471934.rc2654818488@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.rc2654818488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2654850563
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peerbanhelper/package.nix b/pkgs/by-name/pe/peerbanhelper/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +in
> +stdenv.mkDerivation rec {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = [
> +    gradle
> +    jdk

https://github.com/user-attachments/assets/42edcade-51ee-42a7-8ae3-8819bb1a972e

PBH has a Swing UI on darwin but still works when I build with headless jdk, fixed
