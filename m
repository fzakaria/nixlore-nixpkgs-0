From: "bmrips" <bmrips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: add python3 as build input
Date: Tue, 30 Sep 2025 18:26:31 +0000
Message-ID: <447485.rc2392475468@nixpkgs.nixlore.dev>
In-Reply-To: <447485.rc2392229761@nixpkgs.nixlore.dev>
References: <447485@nixpkgs.nixlore.dev> <447485.rc2392229761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447485#discussion_r2392475468
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -72,6 +77,7 @@ let
>          --bash <($out/bin/arduino-cli completion bash) \
>          --zsh <($out/bin/arduino-cli completion zsh) \
>          --fish <($out/bin/arduino-cli completion fish)

Nevermind, I just realized that the shell completion installation is guarded by a `stdenv.buildPlatform.canExecute` check.
