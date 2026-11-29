From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mcphub-nvim: provide mcp-hub executable
Date: Sun, 29 Nov 2026 07:58:59 +0000
Message-ID: <594244.rc4730563537@nixpkgs.nixlore.dev>
In-Reply-To: <594244.patch.a679e8e8db59@nixpkgs.nixlore.dev>
References: <594244@nixpkgs.nixlore.dev> <594244.patch.a679e8e8db59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594244#discussion_r4730563537
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-hub/package.nix b/pkgs/by-name/mc/mcp-hub/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "mcp-hub";
> +  version = "4.2.1";

```suggestion
  version = "4.2.1";
  
  __structuredAttrs = true;
```
