From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutefetch: init at 3.3.0
Date: Sat, 25 Jul 2026 22:10:18 +0000
Message-ID: <543971.rc3651144962@nixpkgs.nixlore.dev>
In-Reply-To: <543971.rc3650959340@nixpkgs.nixlore.dev>
References: <543971@nixpkgs.nixlore.dev> <543971.rc3650959340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543971#discussion_r3651144962
X-GitHub-Login: cybardev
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

bash just runs the script. I was not aware of the non-interactive variant. I'll use that, thanks.
