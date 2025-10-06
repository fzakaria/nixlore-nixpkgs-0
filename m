From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dumpyara: init at 1.1.0
Date: Mon, 06 Oct 2025 18:05:17 +0000
Message-ID: <443108.rc2407757774@nixpkgs.nixlore.dev>
In-Reply-To: <443108.rc2386783825@nixpkgs.nixlore.dev>
References: <443108@nixpkgs.nixlore.dev> <443108.rc2386783825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443108#discussion_r2407757774
X-GitHub-Login: ungeskriptet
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

Wrapped package no longer needed.
