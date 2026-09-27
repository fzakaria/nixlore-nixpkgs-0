From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nwjs: 0.115.0 -> 0.117.0; use finalAttrs, add update script, ...
Date: Sun, 27 Sep 2026 21:14:22 +0000
Message-ID: <567589.rc4116972452@nixpkgs.nixlore.dev>
In-Reply-To: <567589.patch.d17290da4668@nixpkgs.nixlore.dev>
References: <567589@nixpkgs.nixlore.dev> <567589.patch.d17290da4668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567589#discussion_r4116972452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
> @@ -1,56 +1,62 @@
> [...]
>  
>    # update script
>    writeShellApplication,
>    common-updater-scripts,
>    curl,
>    jq,
> +
> +  # opptions

```suggestion
  # options
```
