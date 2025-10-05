From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 13:29:18 +0000
Message-ID: <448839.rc2404486504@nixpkgs.nixlore.dev>
In-Reply-To: <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.patch.948a89c96bdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2404486504
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,34 @@ optionalAttrs allowAliases aliases
> [...]
> +              float
> +              str
> +              path
> +              (attrsOf valueType)
> +              (listOf valueType)
> +            ])
> +            // {
> +              description = "Proper list value";

I'm sure you meant to write `Property list`, but most people are probably so used to calling it plist that it would be more quickly recognizable to just use the shorthand here.

```suggestion
              description = "Plist value";
```
