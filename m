From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worktrunk: init at 0.29.0
Date: Sat, 07 Mar 2026 05:25:18 +0000
Message-ID: <496607.rc2899031694@nixpkgs.nixlore.dev>
In-Reply-To: <496607.rc2885057904@nixpkgs.nixlore.dev>
References: <496607@nixpkgs.nixlore.dev> <496607.rc2885057904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496607#discussion_r2899031694
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  passthru = {
> +    tests.version = testers.testVersion { package = worktrunk; };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Git worktree manager for parallel AI agent workflows";
> +    homepage = "https://github.com/max-sixty/worktrunk";

thank you, respun
