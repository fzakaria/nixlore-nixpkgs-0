From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoupnp: init at 0.5.1
Date: Sat, 25 Oct 2025 03:30:12 +0000
Message-ID: <454205.rc2462405528@nixpkgs.nixlore.dev>
In-Reply-To: <454205.patch.980873322d12@nixpkgs.nixlore.dev>
References: <454205@nixpkgs.nixlore.dev> <454205.patch.980873322d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454205#discussion_r2462405528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoupnp/package.nix b/pkgs/by-name/au/autoupnp/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "Automatic UPnP/NAT-PMP port forwarder via LD_PRELOAD wrapper";
> +    homepage = "https://github.com/projg2/autoupnp";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
```
