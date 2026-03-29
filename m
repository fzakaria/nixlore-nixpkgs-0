From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headlamp, headlamp-server, headlamp-frontend: init at 0.41.0
Date: Sun, 29 Mar 2026 19:03:13 +0000
Message-ID: <504779.rc3006631662@nixpkgs.nixlore.dev>
In-Reply-To: <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
References: <504779@nixpkgs.nixlore.dev> <504779.patch.3711f251d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504779#discussion_r3006631662
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headlamp/package.nix b/pkgs/by-name/he/headlamp/package.nix
> @@ -0,0 +1,221 @@
> [...]
> +  buildGoModule,
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  electron,
> +  makeWrapper,
> +  makeDesktopItem,
> +  copyDesktopItems,
> +  oci-cli,

`oci-cli` is listed as a function argument but is never referenced in this derivation. Please remove it from the argument list to avoid unused inputs and keep the expression minimal.
```suggestion

```
