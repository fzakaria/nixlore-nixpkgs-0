From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 4.0.14 -> 5.0.10
Date: Wed, 19 Nov 2025 23:34:04 +0000
Message-ID: <461983.rc2543877753@nixpkgs.nixlore.dev>
In-Reply-To: <461983.patch.3e45e1b388e5@nixpkgs.nixlore.dev>
References: <461983@nixpkgs.nixlore.dev> <461983.patch.3e45e1b388e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461983#discussion_r2543877753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grafana-image-renderer/package.nix b/pkgs/by-name/gr/grafana-image-renderer/package.nix
> @@ -1,75 +1,29 @@
> [...]
> -    rev = "v${version}";
> -    hash = "sha256-CoQTOzQ7h31B3U0yvJYsgC3uaSyjNNLpD+8uMN+naiQ=";
> -  };
> -
> -  offlineCache = fetchYarnDeps {
> -    yarnLock = src + "/yarn.lock";
> -    hash = "sha256-xZrIoQlPeyGTbFRUQ0M8Tc6YpzsC5IACW0bbZ+HnsOQ=";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
