From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuatara: init at 1631040452-unstable-2025-04-29
Date: Mon, 21 Jul 2025 02:35:23 +0000
Message-ID: <426920.rc2218086897@nixpkgs.nixlore.dev>
In-Reply-To: <426920.patch.aee83dd48915@nixpkgs.nixlore.dev>
References: <426920@nixpkgs.nixlore.dev> <426920.patch.aee83dd48915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426920#discussion_r2218086897
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuatara/package.nix b/pkgs/by-name/tu/tuatara/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  preBuild = ''
> +    export ZIG_LOCAL_CACHE_DIR=$TMPDIR/zig-cache
> +    export ZIG_GLOBAL_CACHE_DIR=$TMPDIR/zig-global-cache
> +  '';
> +
> +  meta = {
> +    description = "A *nix system info fetcher";

```suggestion
    description = "Ziggidy *nix system info fetcher";
```
