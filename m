From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxai: init at 1.1.1
Date: Fri, 19 Sep 2025 16:13:30 +0000
Message-ID: <444178.rc2363490042@nixpkgs.nixlore.dev>
In-Reply-To: <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
References: <444178@nixpkgs.nixlore.dev> <444178.patch.ef4adebc71f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444178#discussion_r2363490042
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxai/package.nix b/pkgs/by-name/tm/tmuxai/package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
Please, you the `finalAttrs` pattern. It improves overridability.
