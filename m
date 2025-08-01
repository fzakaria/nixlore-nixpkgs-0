From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 02:48:18 +0000
Message-ID: <429989.rc2246768805@nixpkgs.nixlore.dev>
In-Reply-To: <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2246768805
X-GitHub-Login: Aleksanaa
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

```suggestion
    description = "Delightful Wayland overlay that displays an animated bongo cat reacting to your keyboard input";
```
