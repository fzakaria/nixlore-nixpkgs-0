From: "alinnow" <alinnow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectdo: init at 1.0.0
Date: Thu, 07 May 2026 04:36:53 +0000
Message-ID: <444705.rc3198966745@nixpkgs.nixlore.dev>
In-Reply-To: <444705.rc3197929978@nixpkgs.nixlore.dev>
References: <444705@nixpkgs.nixlore.dev> <444705.rc3197929978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444705#discussion_r3198966745
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projectdo/package.nix b/pkgs/by-name/pr/projectdo/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  nativeCheckInputs = [
> +    bun
> +    ncurses # for `tput`
> +    nodejs
> +    pnpm
> +    yarn
> +    just
> +    nix

huh. I always had to add them when contributing to upstream. Removed 👍
