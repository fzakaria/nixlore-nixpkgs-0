From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-switch: init at 3.15.0
Date: Fri, 29 May 2026 15:09:51 +0000
Message-ID: <524489.rc3325225645@nixpkgs.nixlore.dev>
In-Reply-To: <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
References: <524489@nixpkgs.nixlore.dev> <524489.patch.9e7f02648690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524489#discussion_r3325225645
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cc-switch/package.nix b/pkgs/by-name/cc/cc-switch/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    description = "All-in-one assistant for Claude Code, Codex, OpenCode, Gemini CLI and other AI coding agents";
> +    homepage = "https://ccswitch.io";
> +    downloadPage = "https://github.com/farion1231/cc-switch";
> +    changelog = "https://github.com/farion1231/cc-switch/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    mainProgram = "cc-switch";
> +    maintainers = with lib.maintainers; [ imcvampire ];
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Is there any reason this shouldn't be `lib.platforms.unix` or `lib.platforms.all`? Nothing here looks like it should break on the BSDs.
