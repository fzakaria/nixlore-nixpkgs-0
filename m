From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Mon, 07 Sep 2026 05:11:13 +0000
Message-ID: <469020.rc3946707695@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3946707695
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -70,25 +80,95 @@ in
> [...]
> +            };
> +
> +            lang = mkOption {
> +              type = lib.types.str;
> +              default = "en";
> +              description = ''
> +                Active language.
> +                Available languages can be found in https://codeberg.org/fairyglade/ly/src/branch/master/res/lang.

```suggestion
                Available languages can be found in <https://codeberg.org/fairyglade/ly/src/branch/master/res/lang>.
```
