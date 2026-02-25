From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Wed, 25 Feb 2026 06:07:01 +0000
Message-ID: <441878.rc2851047250@nixpkgs.nixlore.dev>
In-Reply-To: <441878.rc2795262756@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.rc2795262756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2851047250
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -324,6 +345,28 @@ in
>        '';
>      };
>  
> +    customThemes = mkOption {
> +      type = types.listOf types.package;

Done. Went with singular naming (`home-assistant-theme` / `package that is a Home Assistant theme`) to match the `customComponents` convention. The `name` is used in type error messages.
