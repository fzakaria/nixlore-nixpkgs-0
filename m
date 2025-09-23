From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] witsy: init at 2.14.0
Date: Tue, 23 Sep 2025 06:18:50 +0000
Message-ID: <445258.rc2371273125@nixpkgs.nixlore.dev>
In-Reply-To: <445258.patch.cafbb6ba8abe@nixpkgs.nixlore.dev>
References: <445258@nixpkgs.nixlore.dev> <445258.patch.cafbb6ba8abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445258#discussion_r2371273125
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/witsy/package.nix b/pkgs/by-name/wi/witsy/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +    # Patch forge.config.ts to remove publisher reference
> +    sed -i '/@electron-forge\/publisher-github/d' forge.config.ts
> +
> +  '';
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
> +  env.electronDist = "${electron.dist}";

```suggestion
  env.electronDist = electron.dist;
```
