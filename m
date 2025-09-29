From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 29 Sep 2025 06:05:43 +0000
Message-ID: <443108.rc2386799870@nixpkgs.nixlore.dev>
In-Reply-To: <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.patch.2da27b8c58f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2386799870
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/dumpyara/package.nix b/pkgs/by-name/du/dumpyara/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildFHSEnv,
> +  dumpyara-unwrapped,
> +  runCommand,
> +  dumpyara,
> +  squashfsTools,
> +  zip,
> +}:
> +buildFHSEnv {

Add a comment explaining why FHS env is needed.
