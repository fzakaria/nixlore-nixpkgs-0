From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib/formats: Use .attrs.json where possible
Date: Tue, 26 May 2026 13:12:03 +0000
Message-ID: <524404.rc3303876616@nixpkgs.nixlore.dev>
In-Reply-To: <524404.patch.691dc02df011@nixpkgs.nixlore.dev>
References: <524404@nixpkgs.nixlore.dev> <524404.patch.691dc02df011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524404#discussion_r3303876616
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1012,23 +998,21 @@ optionalAttrs allowAliases aliases
>                    python3Packages.xmltodict
>                    libxml2Python
>                  ];
> -                value = builtins.toJSON value;
> +                value = value;

```suggestion
                inherit value;
```
nit
