From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faustlsp: init at unstable-2025-10-29
Date: Wed, 29 Oct 2025 16:21:19 +0000
Message-ID: <456763.rc2474153603@nixpkgs.nixlore.dev>
In-Reply-To: <456763.patch.f52f3ec6f291@nixpkgs.nixlore.dev>
References: <456763@nixpkgs.nixlore.dev> <456763.patch.f52f3ec6f291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456763#discussion_r2474153603
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faustlsp/package.nix b/pkgs/by-name/fa/faustlsp/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  tree-sitter,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "faustlsp";
> +  version = "unstable-2025-10-29";

```suggestion
  version = "0-unstable-2025-10-29";
```
as per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
