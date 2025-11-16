From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 19:10:25 +0000
Message-ID: <442841.rc2532169104@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.b28b29805be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532169104
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix b/pkgs/development/python-modules/thumbor-plugins-gifv/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = [ webcolors ];
> +
> +  pythonRelaxDeps = [ "webcolors" ];
> +
> +  meta = {
> +    description = "Gifv plugin for Thumbor";
> +    homepage = "https://github.com/thumbor/thumbor-plugins/tree/master/thumbor_plugins/optimizers/gifv";

```suggestion
    homepage = "https://github.com/thumbor/thumbor-plugins/tree/master/thumbor_plugins/optimizers/gifv";
    changelog = "https://github.com/thumbor/thumbor-plugins/releases/tag/${src.tag}";
```
