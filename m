From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peerbanhelper: init at 9.2.3, add nixos module
Date: Wed, 31 Dec 2025 05:13:35 +0000
Message-ID: <471934.rc2654818488@nixpkgs.nixlore.dev>
In-Reply-To: <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
References: <471934@nixpkgs.nixlore.dev> <471934.patch.c3315d634fd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471934#discussion_r2654818488
X-GitHub-Login: Aleksanaa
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

Possible to use headless jdk?
