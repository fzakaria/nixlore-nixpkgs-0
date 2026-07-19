From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codemark: init at 0.7.23
Date: Sun, 19 Jul 2026 22:46:06 +0000
Message-ID: <543462.rc3611496378@nixpkgs.nixlore.dev>
In-Reply-To: <543462.patch.e16d036abc35@nixpkgs.nixlore.dev>
References: <543462@nixpkgs.nixlore.dev> <543462.patch.e16d036abc35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543462#discussion_r3611496378
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codemark/package.nix b/pkgs/by-name/co/codemark/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  # I was not able to disable the failing checks when packaging
> +  # Feel free to fix
> +  doCheck = false;
> +
> +  meta = {
> +    description = "A semantic code bookmarking system for humans and agents";
> +    homepage = "https://danielcardonarojas.github.io/codemark/";

```suggestion
    homepage = "https://danielcardonarojas.github.io/codemark/";
    changelog = "https://github.com/DanielCardonaRojas/codemark/releases/tag/${finalAttrs.src.tag}";
```
