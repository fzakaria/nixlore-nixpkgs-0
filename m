From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: settings with typed options
Date: Mon, 07 Sep 2026 05:01:41 +0000
Message-ID: <469020.rc3946671023@nixpkgs.nixlore.dev>
In-Reply-To: <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
References: <469020@nixpkgs.nixlore.dev> <469020.patch.dea39fe3dce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469020#discussion_r3946671023
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -70,25 +80,95 @@ in
> [...]
> +            custom_sessions = mkOption {
> +              type = lib.types.nullOr lib.types.str;
> +              default = null;
> +              example = "/etc/ly/custom-sessions";
> +              description = ''
> +                Custom sessions directory.
> +                You can specify multiple directories,
> +                e.g. /etc/ly/custom-sessions:/run/current-system/sw/share/ly/custom-sessions

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#roles

```suggestion
                e.g. {file}`/etc/ly/custom-sessions:/run/current-system/sw/share/ly/custom-sessions`
```
