From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sieve-editor-gui: Pin nodejs to nodejs22
Date: Fri, 09 Jan 2026 21:08:23 +0000
Message-ID: <477694.rc2677628980@nixpkgs.nixlore.dev>
In-Reply-To: <477694.patch.2b76436a65d2@nixpkgs.nixlore.dev>
References: <477694@nixpkgs.nixlore.dev> <477694.patch.2b76436a65d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477694#discussion_r2677628980
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sieve-editor-gui/package.nix b/pkgs/by-name/si/sieve-editor-gui/package.nix
> @@ -28,7 +29,7 @@ let
>        '';
>  in
>  
> -buildNpmPackage {
> +buildNpmPackage.override { nodejs = nodejs_22; } {

```suggestion
buildNpmPackage {
```

Doesn't need to be an override, just provide it as normal.
