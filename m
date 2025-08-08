From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bar-rs: init at unstable-2025-11-19
Date: Fri, 08 Aug 2025 18:24:18 +0000
Message-ID: <429052.rc2263737608@nixpkgs.nixlore.dev>
In-Reply-To: <429052.patch.8a547feb0ef6@nixpkgs.nixlore.dev>
References: <429052@nixpkgs.nixlore.dev> <429052.patch.8a547feb0ef6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429052#discussion_r2263737608
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bar-rs/package.nix b/pkgs/by-name/ba/bar-rs/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # because the dependency Iced crate need it
> +  postFixup = ''
> +    wrapProgram "$out/bin/bar-rs" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ wayland ]}" \
> +  '';
> +
> +  meta = {
> +    description = "A simple status bar for hyprland, niri and wayfire, written in rust using iced-rs";

```suggestion
    description = "Status bar for hyprland, niri and wayfire, written in rust using iced-rs";
```
Not start with the definite or an indefinite article.
