From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.zxwy9.evenbettercomments: init at 5.0.7
Date: Sat, 09 Aug 2025 15:04:39 +0000
Message-ID: <432254.rc2264806776@nixpkgs.nixlore.dev>
In-Reply-To: <432254.patch.9de41fd7e612@nixpkgs.nixlore.dev>
References: <432254@nixpkgs.nixlore.dev> <432254.patch.9de41fd7e612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432254#discussion_r2264806776
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -5605,6 +5605,22 @@ let
>            license = lib.licenses.mit;
>          };
>        };
> +
> +      zxwy9.evenbettercomments = buildVscodeMarketplaceExtension {

```suggestion
      zxwy9.evenbettercomments = buildVscodeMarketplaceExtension rec {
```
