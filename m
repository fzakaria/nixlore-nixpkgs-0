From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcp-language-server: use tag instead of rev
Date: Sat, 23 Aug 2025 03:11:11 +0000
Message-ID: <436061.rc2295066525@nixpkgs.nixlore.dev>
In-Reply-To: <436061.patch.ae377cb981aa@nixpkgs.nixlore.dev>
References: <436061@nixpkgs.nixlore.dev> <436061.patch.ae377cb981aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436061#discussion_r2295066525
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mc/mcp-language-server/package.nix b/pkgs/by-name/mc/mcp-language-server/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "mcp-language-server";
> +  version = "0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "isaacphi";
> +    repo = "mcp-language-server";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
for a tag use tag
