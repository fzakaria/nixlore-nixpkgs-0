From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogcli: 0.11.0 -> 0.12.0
Date: Thu, 02 Apr 2026 17:07:22 +0000
Message-ID: <506056.rc3029261896@nixpkgs.nixlore.dev>
In-Reply-To: <506056.patch.589d5fba2c9c@nixpkgs.nixlore.dev>
References: <506056@nixpkgs.nixlore.dev> <506056.patch.589d5fba2c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506056#discussion_r3029261896
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gogcli/package.nix b/pkgs/by-name/go/gogcli/package.nix
> @@ -37,6 +40,7 @@ buildGoModule (finalAttrs: {
>    meta = {
>      description = "CLI tool for interacting with Google APIs (Gmail, Calendar, Drive, and more)";
>      homepage = "https://github.com/steipete/gogcli";
> +    changelog = "https://github.com/steipete/gogcli/blob/main/CHANGELOG.md#0120---2026-03-09";

```suggestion
    changelog = "https://github.com/steipete/gogcli/blob/v${finalAttrs.version}/CHANGELOG.md";
```
