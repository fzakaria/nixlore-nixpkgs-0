From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telegram-delete-all-messages: init at 0.0.2
Date: Mon, 10 Nov 2025 16:06:21 +0000
Message-ID: <459764.rc2511146448@nixpkgs.nixlore.dev>
In-Reply-To: <459764.rc2508657494@nixpkgs.nixlore.dev>
References: <459764@nixpkgs.nixlore.dev> <459764.rc2508657494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459764#discussion_r2511146448
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegram-delete-all-messages/package.nix b/pkgs/by-name/te/telegram-delete-all-messages/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "telegram-delete-all-messages";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "pengwius";

If that's the case, you should open a PR with the upstream, then use the upstream with `fetchpatch` to apply the patch from the PR.
