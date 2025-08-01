From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 12:55:11 +0000
Message-ID: <429989.rc2247913354@nixpkgs.nixlore.dev>
In-Reply-To: <429989.rc2246768805@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.rc2246768805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2247913354
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    install -Dm755 scripts/find_input_devices.sh $out/bin/bongocat-find-devices
> +
> +    runHook postInstall
> +  '';
> +
> +  # Package information
> +  meta = {
> +    description = "Delightful Wayland overlay that displays an animated bongo cat reacting to your keyboard input!";

https://github.com/NixOS/nixpkgs/blob/43b928e0f8c1be83f2571478816913a425068eb1/pkgs/README.md#meta-attributes
https://github.com/user-attachments/assets/67d6f2d5-21db-4b5e-b228-c9af73d1fb5e
