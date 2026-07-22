From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cubyz: init at 0.4.2
Date: Wed, 22 Jul 2026 01:17:15 +0000
Message-ID: <455683.rc3626750049@nixpkgs.nixlore.dev>
In-Reply-To: <455683.rc3609122331@nixpkgs.nixlore.dev>
References: <455683@nixpkgs.nixlore.dev> <455683.rc3609122331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455683#discussion_r3626750049
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cubyz/libs.nix b/pkgs/by-name/cu/cubyz/libs.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    zig_0_16.hook
> +  ];
> +
> +  zigBuildFlags = [
> +    "-Dtarget=native-linux-musl"

Left over from 0.1.1 version, seems to work without it just fine now, removed.
