From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bandcamp-dl: init at 0.0.17
Date: Tue, 17 Mar 2026 16:15:57 +0000
Message-ID: <466547.rc2947966118@nixpkgs.nixlore.dev>
In-Reply-To: <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
References: <466547@nixpkgs.nixlore.dev> <466547.patch.69a3a34adef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466547#discussion_r2947966118
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bandcamp-dl/package.nix b/pkgs/by-name/ba/bandcamp-dl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "bandcamp-dl";
> +    tag = "v${version}";
> +    hash = "sha256-PNyVEzwRMXE0AtTTg+JyWw6+FSuxobi3orXuxkG0kxw=";
> +  };
> +
> +  build-system = with python3Packages; [
> +    setuptools
> +    wheel

```suggestion
```
