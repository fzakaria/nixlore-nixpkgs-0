From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: init at 0.2.1
Date: Sun, 27 Sep 2026 20:01:36 +0000
Message-ID: <564679.rc4116745194@nixpkgs.nixlore.dev>
In-Reply-To: <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
References: <564679@nixpkgs.nixlore.dev> <564679.patch.5bfd8ef67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564679#discussion_r4116745194
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "0.2.1";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "maniacx";
> +    repo = "BudsLink";
> +    rev = "7405f6343f8390b5a78e358d3ad4c0870b2270bd";

```suggestion
    tag = "v${finalAttrs.version}";
```
