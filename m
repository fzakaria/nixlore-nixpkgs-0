From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-mcp-server: init at 1.14.0
Date: Sat, 01 Aug 2026 12:00:54 +0000
Message-ID: <545338.rc3695563617@nixpkgs.nixlore.dev>
In-Reply-To: <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
References: <545338@nixpkgs.nixlore.dev> <545338.patch.7f09081b0036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545338#discussion_r3695563617
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-mcp-server/package.nix b/pkgs/by-name/mo/mongodb-mcp-server/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  nodejs = nodejs_24;
> +  pnpm = pnpm_11;
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mongodb-mcp-server";
> +  version = "1.14.0";
> +
> +  # new required stdenv options

```suggestion
```
correct, so you don't need to treat it specially
