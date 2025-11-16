From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.wakatime.vscode-wakatime 25.3.2 -> 25.4.0
Date: Sun, 16 Nov 2025 11:40:45 +0000
Message-ID: <458825.rc2531867594@nixpkgs.nixlore.dev>
In-Reply-To: <458825.patch.0a95ce3f479f@nixpkgs.nixlore.dev>
References: <458825@nixpkgs.nixlore.dev> <458825.patch.0a95ce3f479f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458825#discussion_r2531867594
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix b/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
> @@ -1,16 +1,21 @@
> [...]
> +  lib,
> +  vscode-utils,
> +  vscode-extension-update-script,
> +}:
>  let
>    inherit (vscode-utils) buildVscodeMarketplaceExtension;
>  in
>  buildVscodeMarketplaceExtension {

```suggestion
vscode-utils.buildVscodeMarketplaceExtension {
```
