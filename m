From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedump: init at 1.10.0
Date: Sun, 01 Mar 2026 03:46:04 +0000
Message-ID: <450085.rc2868344473@nixpkgs.nixlore.dev>
In-Reply-To: <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
References: <450085@nixpkgs.nixlore.dev> <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450085#discussion_r2868344473
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedump/package.nix b/pkgs/by-name/on/onedump/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, installShellFiles
> +, stdenv
> +,
> +}:
> +
> +buildGoModule rec {

`finalAttrs` is prefered, see https://github.com/NixOS/nixpkgs/issues/315337

```suggestion
buildGoModule (finalAttrs: {
```
