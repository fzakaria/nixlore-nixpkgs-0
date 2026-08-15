From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff-full: init
Date: Sat, 15 Aug 2026 16:27:23 +0000
Message-ID: <549309.rc3789760204@nixpkgs.nixlore.dev>
In-Reply-To: <549309.patch.e658fa3a9d58@nixpkgs.nixlore.dev>
References: <549309@nixpkgs.nixlore.dev> <549309.patch.e658fa3a9d58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549309#discussion_r3789760204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/groff-full/package.nix b/pkgs/by-name/gr/groff-full/package.nix
> @@ -0,0 +1,16 @@
> [...]
> +    enableHtml = true;
> +    enableIconv = true;
> +    enableLibuchardet = true;
> +    enableUrwFonts = true;
> +  }
> +  // removeAttrs args [ "groff" ]
> +)).overrideAttrs
> +  { __structuredAttrs = true; }

```suggestion
))
```
we should not do that according to the contributing guide.
