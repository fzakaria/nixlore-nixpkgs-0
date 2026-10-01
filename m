From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectdo: init at 1.0.0
Date: Thu, 01 Oct 2026 18:29:53 +0000
Message-ID: <444705.rc4159003047@nixpkgs.nixlore.dev>
In-Reply-To: <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
References: <444705@nixpkgs.nixlore.dev> <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444705#discussion_r4159003047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectdo/package.nix b/pkgs/by-name/pr/projectdo/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-bdSwpfHipL1fuXjvVifaKNV477JENYu7SxKMpk3ZP6o=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  dontConfigure = true;
> +  dontBuild = true;

```suggestion
```
Please only disable them if they break something
