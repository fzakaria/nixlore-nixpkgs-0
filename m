From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openclaw: init at 2026.2.26
Date: Fri, 30 Jan 2026 20:14:55 +0000
Message-ID: <485407.rc2747847864@nixpkgs.nixlore.dev>
In-Reply-To: <485407.patch.adc9c1e8dcac@nixpkgs.nixlore.dev>
References: <485407@nixpkgs.nixlore.dev> <485407.patch.adc9c1e8dcac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485407#discussion_r2747847864
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  meta = {
> +    description = "Your own personal AI assistant. Any OS. Any Platform. The lobster way";
> +    homepage = "https://molt.bot";
> +    changelog = "https://github.com/openclaw/openclaw/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "openclaw";
> +    maintainers = with lib.maintainers; [ chrisportela ];
> +    platforms = lib.platforms.all;

No, only the ones for which we have a hash for pnpmDeps.
