From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Mon, 30 Mar 2026 22:16:27 +0000
Message-ID: <501366.rc3012464447@nixpkgs.nixlore.dev>
In-Reply-To: <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev> <501366.patch.26e9b1967982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#discussion_r3012464447
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      name = finalAttrs.pname;
> +      exec = finalAttrs.pname;
> +      icon = finalAttrs.pname; # Matches the PNG name we installed earlier
> +      desktopName = "WeBeep Sync";
> +      comment = finalAttrs.meta.description;
> +      categories = [ "Education" ];
> +    })
> +  ];

```suggestion
  ];
  
  passthru.updateScript = nix-update-script { };
```
