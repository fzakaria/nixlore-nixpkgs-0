From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 29 Sep 2025 05:56:18 +0000
Message-ID: <443108.rc2386783825@nixpkgs.nixlore.dev>
In-Reply-To: <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2386783825
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  squashfsTools,
> +  zip,
> +}:
> +buildFHSEnv {
> +  pname = "dumpyara";
> +  inherit (dumpyara-unwrapped) version;
> +
> +  strictDeps = true;

Does `strictDeps` do anything for `buildFHSEnv`?
