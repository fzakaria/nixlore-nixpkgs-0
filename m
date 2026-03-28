From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vrcvideocacher: init at 2026.4.4
Date: Sat, 28 Mar 2026 07:15:58 +0000
Message-ID: <503358.rc3004430166@nixpkgs.nixlore.dev>
In-Reply-To: <503358.patch.f419f35cff24@nixpkgs.nixlore.dev>
References: <503358@nixpkgs.nixlore.dev> <503358.patch.f419f35cff24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503358#discussion_r3004430166
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcvideocacher/package.nix b/pkgs/by-name/vr/vrcvideocacher/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +      categories = [ "Utility" ];
> +    })
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A tool to cache VRChat videos locally and fix YouTube videos that fail to load";

As per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes:

> meta.description must:
> - Not start with the definite or an indefinite article.

```suggestion
    description = "Cache VRChat videos locally and fix YouTube videos that fail to load";
```
