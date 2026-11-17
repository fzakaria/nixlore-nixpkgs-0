From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 17 Nov 2026 22:41:06 +0000
Message-ID: <521460.rc4606776616@nixpkgs.nixlore.dev>
In-Reply-To: <521460.patch.519d3dbfb8e8@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.patch.519d3dbfb8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r4606776616
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +        "Game"
> +        "Utility"
> +      ];
> +      startupWMClass = "Greenlight";
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };

```suggestion
  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; }
```
