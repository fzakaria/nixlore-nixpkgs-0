From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rode-central: init at 2.0.101-212
Date: Sun, 12 Oct 2025 07:58:33 +0000
Message-ID: <451229.rc2423389464@nixpkgs.nixlore.dev>
In-Reply-To: <451229.r3327962116@nixpkgs.nixlore.dev>
References: <451229@nixpkgs.nixlore.dev> <451229.r3327962116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451229#discussion_r2423389464
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rodecentral/package.nix b/pkgs/by-name/ro/rodecentral/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  dontFixup = true;

```suggestion
```
