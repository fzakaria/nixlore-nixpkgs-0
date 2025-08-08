From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.14.0 -> 0.19.0
Date: Fri, 08 Aug 2025 12:49:14 +0000
Message-ID: <431955.rc2262887097@nixpkgs.nixlore.dev>
In-Reply-To: <431955.patch.d195495b9944@nixpkgs.nixlore.dev>
References: <431955@nixpkgs.nixlore.dev> <431955.patch.d195495b9944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431955#discussion_r2262887097
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -49,7 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      "--skip=includes_base_instructions_override_in_request" # Fails with 'stream ended unexpectedly: InternalAgentDied'
>      "--skip=includes_user_instructions_message_in_request" # Fails with 'stream ended unexpectedly: InternalAgentDied'
>      "--skip=originator_config_override_is_used" # Fails with 'stream ended unexpectedly: InternalAgentDied'
> -    "--skip=azure_overrides_assign_properties_used_for_responses_url" # Panics
> +    "--skip=azure_overrides_assign_properties_used_for_responses_url" # Fails with 'called `Result::unwrap()` on an `Err` value: NotPresent'

Nit: prefer adding comments on the line before, not at the same line.
