From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert ".devcontainer: nixfmt-rfc-style -> nixfmt"
Date: Tue, 05 Aug 2025 22:57:47 +0000
Message-ID: <431258.rc2255498979@nixpkgs.nixlore.dev>
In-Reply-To: <431258.patch.33fdeee5d4a6@nixpkgs.nixlore.dev>
References: <431258@nixpkgs.nixlore.dev> <431258.patch.33fdeee5d4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431258#discussion_r2255498979
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.devcontainer/devcontainer.json b/.devcontainer/devcontainer.json
> @@ -5,7 +5,7 @@
>      "ghcr.io/devcontainers/features/nix:1": {
>        // fails in the devcontainer sandbox, enable sandbox via config instead
>        "multiUser": false,
> -      "packages": "nixpkgs.nixd,nixpkgs.nixfmt",
> +      "packages": "nixpkgs.nixd,nixpkgs.nixfmt-rfc-style",

Perhaps worth a quick comment with a link to https://github.com/NixOS/nixpkgs/issues/425583.

(I don't know how we're doing comments in json, but it seems to work, per line 6 above)
