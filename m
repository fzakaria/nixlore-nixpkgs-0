From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] worm-hole: init at 4.1.1
Date: Sat, 06 Jun 2026 17:49:52 +0000
Message-ID: <528166.rc3367970793@nixpkgs.nixlore.dev>
In-Reply-To: <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
References: <528166@nixpkgs.nixlore.dev> <528166.patch.ae5cbb57df0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528166#discussion_r3367970793
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worm-hole/package.nix b/pkgs/by-name/wo/worm-hole/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-Yo/vAO4rCPNKmVT8cxO7VjBvr3M8iYxPQanlJVc+e3E=";
> +
> +  meta = {
> +    description = "CLI tool to easily jump between directories";
> +    homepage = "https://gitlab.com/Rignchen/worm_hole";
> +    changelog = "https://gitlab.com/Rignchen/worm_hole/-/releases/v${finalAttrs.version}";

`https://gitlab.com/Rignchen/worm_hole/-/releases/v4.0.1` doesn't even exist

```suggestion
    changelog = "https://gitlab.com/Rignchen/worm_hole/-/releases/${finalAttrs.src.tag}";
```
