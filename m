From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stock-tui: init at 0.1.0
Date: Sun, 18 Jan 2026 05:50:27 +0000
Message-ID: <480913.rc2702143111@nixpkgs.nixlore.dev>
In-Reply-To: <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
References: <480913@nixpkgs.nixlore.dev> <480913.patch.b64ef425347b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480913#discussion_r2702143111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stock-tui/package.nix b/pkgs/by-name/st/stock-tui/package.nix
> @@ -0,0 +1,33 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule {

```suggestion
buildGoModule (finalAttrs: {
```
