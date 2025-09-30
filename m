From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add python3 as build input
Date: Tue, 30 Sep 2025 16:08:29 +0000
Message-ID: <447485.rc2392142643@nixpkgs.nixlore.dev>
In-Reply-To: <447485@nixpkgs.nixlore.dev>
References: <447485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447485#discussion_r2392142643
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -33,6 +36,8 @@ let
>  
>      vendorHash = "sha256-msv+ZG6uabTtPDVcRksRd8UTSpoztMKw3YGxvhJr26w=";
>  
> +    buildInputs = [ python3 ];

Is this needed?
