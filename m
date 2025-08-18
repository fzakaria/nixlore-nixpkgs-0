From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.92.2 -> 0.98.0
Date: Mon, 18 Aug 2025 22:00:36 +0000
Message-ID: <434824.rc2283588148@nixpkgs.nixlore.dev>
In-Reply-To: <434824.patch.54bcda1c432e@nixpkgs.nixlore.dev>
References: <434824@nixpkgs.nixlore.dev> <434824.patch.54bcda1c432e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434824#discussion_r2283588148
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grype/package.nix b/pkgs/by-name/gr/grype/package.nix
> @@ -133,4 +134,6 @@ buildGoModule (finalAttrs: {
>      ];
>      mainProgram = "grype";
>    };
> +
> +  passthru.updateScript = nix-update-script { attrPath = "grype"; };

`attrPath` is implied

```suggestion
  passthru.updateScript = nix-update-script { };
```
