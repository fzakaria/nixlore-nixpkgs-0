From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Thu, 09 Oct 2025 03:36:19 +0000
Message-ID: <442841.rc2415485287@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2415485287
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix b/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  pythonRelaxDeps = [ "webcolors" ];
> +
> +  meta = {
> +    description = "Gifv plugin for Thumbor";
> +    homepage = "https://github.com/thumbor/thumbor-plugins/tree/master/thumbor_plugins/optimizers/gifv";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.sephi ];

```suggestion
    maintainers = [ lib.maintainers.sephi ];
    platforms = lib.platforms.linux;
```
