From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chameleonultragui: init at 1.3
Date: Sun, 01 Mar 2026 04:04:41 +0000
Message-ID: <455441.rc2868379883@nixpkgs.nixlore.dev>
In-Reply-To: <455441.patch.033ce4d4815b@nixpkgs.nixlore.dev>
References: <455441@nixpkgs.nixlore.dev> <455441.patch.033ce4d4815b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455441#discussion_r2868379883
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chameleonultragui/package.nix b/pkgs/by-name/ch/chameleonultragui/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +        "chameleonultra"
> +        "chameleonlite"
> +      ];
> +    })
> +  ];
> +
> +  meta = {
> +    description = "A cross platform GUI for the Chameleon Ultra written in flutter";

[meta-attributes](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
```suggestion
    description = "Cross platform GUI for the Chameleon Ultra written in flutter";
```
