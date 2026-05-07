From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nxdumpclient: init at 1.1.4
Date: Thu, 07 May 2026 00:32:06 +0000
Message-ID: <512900.rc3198301022@nixpkgs.nixlore.dev>
In-Reply-To: <512900.patch.a7eee90e6d15@nixpkgs.nixlore.dev>
References: <512900@nixpkgs.nixlore.dev> <512900.patch.a7eee90e6d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512900#discussion_r3198301022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxdumpclient/package.nix b/pkgs/by-name/nx/nxdumpclient/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  mesonFlags = [
> +    (lib.mesonEnable "libportal" false)
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A client program for dumping over USB with nxdumptool";

```suggestion
    description = "Client program for dumping over USB with nxdumptool";
```

nit: minor stylistic issue, feel free to fix it with one of the next updates
