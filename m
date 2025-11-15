From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: 1.200 -> 1.301
Date: Sat, 15 Nov 2025 18:55:19 +0000
Message-ID: <462000.rc2530071491@nixpkgs.nixlore.dev>
In-Reply-To: <462000.patch.04dbe16402e9@nixpkgs.nixlore.dev>
References: <462000@nixpkgs.nixlore.dev> <462000.patch.04dbe16402e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462000#discussion_r2530071491
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -1,17 +1,18 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/githubnext/monaspace/releases/download/v${finalAttrs.version}/monaspace-v${finalAttrs.version}.zip";
> -    stripRoot = false;
> -    hash = "sha256-j1xQYVxfTNDVuzCKvT5FbU29t8XsH4XqcZ477sjydts=";
> +  src = fetchFromGitHub {
> +    owner = "githubnext";
> +    repo = "monaspace";
> +    tag = "v1.301";

```suggestion
    tag = "v${finalAttrs.version}";
```
