From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nctl: init at 1.23.0
Date: Sun, 29 Nov 2026 23:34:49 +0000
Message-ID: <592743.rc4733714588@nixpkgs.nixlore.dev>
In-Reply-To: <592743.patch.c1e7c467ae58@nixpkgs.nixlore.dev>
References: <592743@nixpkgs.nixlore.dev> <592743.patch.c1e7c467ae58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592743#discussion_r4733714588
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/nctl/package.nix b/pkgs/by-name/nc/nctl/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "nctl";
> +  version = "1.23.0";
> +
> +  __structuredAttrs = true;
> +

```suggestion
  __structuredAttrs = true;
  __darwinAllowLocalNetworking = true;
```
To allow the tests to bind to the local host on Darwin.
