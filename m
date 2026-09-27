From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: init at 0.2.1
Date: Sun, 27 Sep 2026 20:46:25 +0000
Message-ID: <564679.rc4116890331@nixpkgs.nixlore.dev>
In-Reply-To: <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
References: <564679@nixpkgs.nixlore.dev> <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564679#discussion_r4116890331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    glib
> +    gtk4
> +    libadwaita
> +    gjs
> +    bluez

```suggestion
    libadwaita
```
not sure, but this was not required on my system
