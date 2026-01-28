From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/n8n: add custom nodes option
Date: Wed, 28 Jan 2026 23:13:23 +0000
Message-ID: <484577.rc2738999145@nixpkgs.nixlore.dev>
In-Reply-To: <484577.patch.267c9bbb92df@nixpkgs.nixlore.dev>
References: <484577@nixpkgs.nixlore.dev> <484577.patch.267c9bbb92df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484577#discussion_r2738999145
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix b/pkgs/by-name/n8/n8n-nodes-carbonejs/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "n8n-nodes-carbonejs";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "jreyesr";
> +    repo = "n8n-nodes-carbonejs";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
