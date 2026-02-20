From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdarr: init at 2.58.02
Date: Fri, 20 Feb 2026 00:23:34 +0000
Message-ID: <489388.rc2830776881@nixpkgs.nixlore.dev>
In-Reply-To: <489388.patch.6c7513ecb8eb@nixpkgs.nixlore.dev>
References: <489388@nixpkgs.nixlore.dev> <489388.patch.6c7513ecb8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489388#discussion_r2830776881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  paths = [
> +    tdarr-server
> +    tdarr-node
> +  ];
> +
> +  passthru = {
> +    inherit tdarr-server tdarr-node;
> +    # Aliases for convenience

```suggestion
```
