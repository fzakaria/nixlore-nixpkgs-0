From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dispatcharr: init at 0.28.2
Date: Tue, 04 Aug 2026 08:21:39 +0000
Message-ID: <548530.rc3710655280@nixpkgs.nixlore.dev>
In-Reply-To: <548530.rc3708153922@nixpkgs.nixlore.dev>
References: <548530@nixpkgs.nixlore.dev> <548530.rc3708153922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548530#discussion_r3710655280
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dispatcharr/package.nix b/pkgs/by-name/di/dispatcharr/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +      .packages["node_modules/webworkify-webpack"] |= {
> +        version: "2.1.5",
> +        resolved: "https://registry.npmjs.org/webworkify-webpack/-/webworkify-webpack-2.1.5.tgz",
> +        integrity: "sha512-2akF8FIyUvbiBBdD+RoHpoTbHMQF2HwjcxfDvgztAX5YwbZNyrtfUMgvfgFVsgDhDPVTlkbb5vyasqDHfIDPQw==",
> +        license: "MIT"
> +      }
> +      | .packages["node_modules/mpegts.js"].dependencies["webworkify-webpack"] = "2.1.5"
> +    ' "$lockfile" | ${lib.getExe' moreutils "sponge"} "$lockfile"

Done.
