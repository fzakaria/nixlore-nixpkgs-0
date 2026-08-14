From: "Q00" <Q00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ouroboros-ai: init at 0.51.1
Date: Fri, 14 Aug 2026 05:39:53 +0000
Message-ID: <551171.rc3781374120@nixpkgs.nixlore.dev>
In-Reply-To: <551171.rc3756286874@nixpkgs.nixlore.dev>
References: <551171@nixpkgs.nixlore.dev> <551171.rc3756286874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551171#discussion_r3781374120
X-GitHub-Login: Q00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/ouroboros-ai/package.nix b/pkgs/by-name/ou/ouroboros-ai/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  # The test suite drives agent runtimes and writes to a real state directory,
> +  # so it is not usable in the sandbox. Check the entry points instead.
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "ouroboros" ];
> +
> +  passthru.updateScript = nix-update-script { };

Removed. I didn't know it was already the default. thanks.
