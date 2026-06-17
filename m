From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leetsolve: init at 1.2.0
Date: Wed, 17 Jun 2026 20:23:22 +0000
Message-ID: <529659.rc3431208465@nixpkgs.nixlore.dev>
In-Reply-To: <529659.rc3431199301@nixpkgs.nixlore.dev>
References: <529659@nixpkgs.nixlore.dev> <529659.rc3431199301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529659#discussion_r3431208465
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/leetsolv/package.nix b/pkgs/by-name/le/leetsolv/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Spaced repetition CLI for DSA and LeetCode";
> +    homepage = "https://github.com/eannchen/leetsolv";
> +    changelog = "https://github.com/eannchen/leetsolv/releases/tag/v${finalAttrs.version}";

No. This breaks when you override src. This is not the correct fix.
