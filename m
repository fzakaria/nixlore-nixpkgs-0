From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nls-cli: init at 0.8.0
Date: Thu, 27 Aug 2026 13:12:13 +0000
Message-ID: <543004.rc3872015658@nixpkgs.nixlore.dev>
In-Reply-To: <543004.patch.5f075b390780@nixpkgs.nixlore.dev>
References: <543004@nixpkgs.nixlore.dev> <543004.patch.5f075b390780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543004#discussion_r3872015658
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nl/nls-cli/package.nix b/pkgs/by-name/nl/nls-cli/package.nix
> @@ -0,0 +1,32 @@
> +{
> +  lib,
> +  buildGoModule,
> +  fetchFromGitHub,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
consider using `finalAttrs`, but not required
