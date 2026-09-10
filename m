From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-applet-workspace-icons: init at 1.2.0
Date: Thu, 10 Sep 2026 12:40:39 +0000
Message-ID: <559480.rc3979136472@nixpkgs.nixlore.dev>
In-Reply-To: <559480.patch.00c7167db91f@nixpkgs.nixlore.dev>
References: <559480@nixpkgs.nixlore.dev> <559480.patch.00c7167db91f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559480#discussion_r3979136472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-applett-workspace-icons/package.nix b/pkgs/by-name/co/cosmic-ext-applett-workspace-icons/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    "targetdir"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Workspace Icons is a COSMIC panel applet that adds application icons to numbered workspaces.";

```suggestion
    description = "Workspace Icons is a COSMIC panel applet that adds application icons to numbered workspaces";
```
