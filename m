From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] projectdo: init at 1.0.0
Date: Wed, 06 May 2026 22:35:43 +0000
Message-ID: <444705.rc3197929978@nixpkgs.nixlore.dev>
In-Reply-To: <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
References: <444705@nixpkgs.nixlore.dev> <444705.patch.beb52b7f7969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444705#discussion_r3197929978
X-GitHub-Login: SuperSandro2000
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

```suggestion
    ncurses # for `tput`
```
The tests do not show a difference in output without those. 😅
