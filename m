From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pathplanner: init at 2026.1.2
Date: Mon, 25 May 2026 21:39:34 +0000
Message-ID: <499329.rc3300048297@nixpkgs.nixlore.dev>
In-Reply-To: <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
References: <499329@nixpkgs.nixlore.dev> <499329.patch.eecf7a5821cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499329#discussion_r3300048297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [
> +    pkgs.util-linux # For libblkid
> +    pkgs.xz # For liblzma
> +  ];
> +
> +  configurePhase = ''
> +    runHook postConfigure
> +  '';

```suggestion
```
