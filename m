From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prefab-ui: init at 0.19.1
Date: Sun, 09 Aug 2026 20:13:35 +0000
Message-ID: <510123.rc3745096780@nixpkgs.nixlore.dev>
In-Reply-To: <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
References: <510123@nixpkgs.nixlore.dev> <510123.patch.8d8cdf8cfe09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510123#discussion_r3745096780
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prefab-ui/default.nix b/pkgs/development/python-modules/prefab-ui/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-caSsMR6Il4D1l9Y1ScdN5HZ4TPG2YyB6JzctDt+W3WE=";
> +  };
> +
> +  patches = [
> +    # Fix packaging of static skills directory.
> +    (fetchpatch {
> +      # This commit has been submitted in a PR to the upstream repo: https://github.com/PrefectHQ/prefab/pull/433.

https://github.com/NixOS/nixpkgs/issues/476406
