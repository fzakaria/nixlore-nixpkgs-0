From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sheets: init at 0.1.0
Date: Wed, 22 Apr 2026 18:12:48 +0000
Message-ID: <506773.rc3126014329@nixpkgs.nixlore.dev>
In-Reply-To: <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
References: <506773@nixpkgs.nixlore.dev> <506773.patch.4e9180f41db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506773#discussion_r3126014329
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sheets/package.nix b/pkgs/by-name/sh/sheets/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-WWtAt0+W/ewLNuNgrqrgho5emntw3rZL9JTTbNo4GsI=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];

```suggestion
  ];
  
  passthru.updateScript = nix-update-script { };
```
