From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sessiond: init at 0.1.1
Date: Mon, 27 Jul 2026 07:33:41 +0000
Message-ID: <546074.rc3655211673@nixpkgs.nixlore.dev>
In-Reply-To: <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
References: <546074@nixpkgs.nixlore.dev> <546074.patch.1d838ddcdade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546074#discussion_r3655211673
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sessiond/package.nix b/pkgs/by-name/se/sessiond/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +  pname = "sessiond";
> +  version = "0.1.0";
> +
> +  cargoHash = "sha256-rUVMmj7PisCjBLyfHYJZBcwppGbvbWc/MZRuXVSRIjQ=";
> +
> +  src = fetchgit {
> +    url = "https://tangled.org/r0chd.pl/sessiond";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
