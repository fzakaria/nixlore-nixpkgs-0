From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprmoncfg: init at 1.7.0
Date: Sat, 06 Jun 2026 22:55:28 +0000
Message-ID: <524473.rc3368405962@nixpkgs.nixlore.dev>
In-Reply-To: <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
References: <524473@nixpkgs.nixlore.dev> <524473.patch.060236fbb043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524473#discussion_r3368405962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprmoncfg/package.nix b/pkgs/by-name/hy/hyprmoncfg/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/crmne/hyprmoncfg/internal/buildinfo.Version=${finalAttrs.version}"
> +    "-X github.com/crmne/hyprmoncfg/internal/buildinfo.Commit=be34b6c"

```suggestion
    "-X github.com/crmne/hyprmoncfg/internal/buildinfo.Commit=0000000"
```
We do not want to manually update this.
