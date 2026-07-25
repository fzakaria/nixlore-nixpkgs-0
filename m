From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutefetch: init at 3.3.0
Date: Sat, 25 Jul 2026 20:24:55 +0000
Message-ID: <543971.rc3650959340@nixpkgs.nixlore.dev>
In-Reply-To: <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev> <543971.patch.f16c5d14d6e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971#discussion_r3650959340
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cutefetch/package.nix b/pkgs/by-name/cu/cutefetch/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-+u2MhI0Ti+0V0ffr3ilBXSe9XjzDkzFS18gPQomK4gA=";
> +  };
> +
> +  strictDeps = true;
> +
> +  buildInputs = [
> +    bash

```suggestion
    bashNonInteractive
```
Do users specifically interact with Bash for this program, or is it just to run scripts?
