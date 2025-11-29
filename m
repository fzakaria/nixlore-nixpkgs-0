From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pspy: init at 1.2.1
Date: Sat, 29 Nov 2025 10:34:29 +0000
Message-ID: <465624.rc2572945259@nixpkgs.nixlore.dev>
In-Reply-To: <465624.rc2572867973@nixpkgs.nixlore.dev>
References: <465624@nixpkgs.nixlore.dev> <465624.rc2572867973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465624#discussion_r2572945259
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/pspy/package.nix b/pkgs/by-name/ps/pspy/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  env.CGO_ENABLED = "0";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"

We now extract the commit hash in src.postFetch!
