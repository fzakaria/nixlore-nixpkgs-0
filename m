From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.zxwy9.evenbettercomments: init at 5.0.7
Date: Sat, 09 Aug 2025 15:04:32 +0000
Message-ID: <432254.rc2264806693@nixpkgs.nixlore.dev>
In-Reply-To: <432254.patch.9de41fd7e612@nixpkgs.nixlore.dev>
References: <432254@nixpkgs.nixlore.dev> <432254.patch.9de41fd7e612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432254#discussion_r2264806693
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -5605,6 +5605,22 @@ let
> [...]
> +          publisher = "Tion";
> +          version = "5.0.7";
> +          hash = "sha256-DiII4jFoaBkyQRt7BCAWgCMfYZt4GicRAdo8F4+g0bo=";
> +        };
> +        meta = {
> +          description = "Improve your code commenting by using stylised comments for Alerts, Infos, Warnings, TODOs, and more!";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Tion.evenbettercomments";
> +          homepage = "";

```suggestion
          homepage = "https://github.com/Zxynine/EvenBetterComments";
          changelog = "https://github.com/Zxynine/EvenBetterComments/blob/${mktplcRef.version}/CHANGELOG.md";
```
