From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] obsidian-headless: init at 0.0.9
Date: Sun, 14 Jun 2026 00:06:20 +0000
Message-ID: <508487.rc3408786015@nixpkgs.nixlore.dev>
In-Reply-To: <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
References: <508487@nixpkgs.nixlore.dev> <508487.patch.76bb735eff1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508487#discussion_r3408786015
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian-headless/package.nix b/pkgs/by-name/ob/obsidian-headless/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "obsidianmd";
> +    repo = "obsidian-headless";
> +    rev = "5f51535b744625ee2cf47d61f704d4d9276590b7";
> +    hash = "sha256-RnLiCbAgetMO8pXYNjNW7fPeR8O7/Zz2i/x5OXOL+8U=";

```suggestion
    hash = "sha256-zjMdOCuOMMvBZhrXf7nkz8sYAQ0vU+TzyHhlwIbEfHU=";
```
