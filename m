From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ls: init at 5.10.0
Date: Fri, 24 Apr 2026 10:06:15 +0000
Message-ID: <512764.rc3136954916@nixpkgs.nixlore.dev>
In-Reply-To: <512764.patch.e46692f7db2e@nixpkgs.nixlore.dev>
References: <512764@nixpkgs.nixlore.dev> <512764.patch.e46692f7db2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512764#discussion_r3136954916
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-ls/package.nix b/pkgs/by-name/gi/git-ls/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  gitMinimal,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "git-ls";
> +  version = "5.10.0";
> +
> +  __structuredAttrs = true;

```suggestion
  __structuredAttrs = true;
  strictDeps = true;
```
while we're at it
