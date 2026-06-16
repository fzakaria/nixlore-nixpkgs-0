From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/llama-cpp: switch to RFC42-style settings
Date: Tue, 16 Jun 2026 21:20:54 +0000
Message-ID: <528626.rc3424108013@nixpkgs.nixlore.dev>
In-Reply-To: <528626.rc3413545282@nixpkgs.nixlore.dev>
References: <528626@nixpkgs.nixlore.dev> <528626.rc3413545282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528626#discussion_r3424108013
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
> @@ -2,188 +2,173 @@
> [...]
> +      [ "services" "llama-cpp" "settings" "models-dir" ]
> +    )
> +    (lib.mkRemovedOptionModule [ "services" "llama-cpp" "modelsPreset" ] ''
> +      Using a Nix attribute set for configuring model presets is no longer
> +      supported. However, it's possible to use
> +      `services.llama-cpp.settings.models-preset` to provide a path to an INI
> +      file with desired options.
> +    '')

It's already mentioned in the release notes: https://github.com/NixOS/nixpkgs/pull/528626/changes#diff-73555ac954d04c540c86f7afa5c96248c60500afbb69d6d1edf97b0cc97c15b8R25

I can copy the mkRemovedOptionModule error string to the release notes if needed.
