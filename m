From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: add darwin support
Date: Tue, 28 Jul 2026 12:28:16 +0000
Message-ID: <546651.rc3665477119@nixpkgs.nixlore.dev>
In-Reply-To: <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
References: <546651@nixpkgs.nixlore.dev> <546651.patch.0b9cb6246201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546651#discussion_r3665477119
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
> @@ -15,10 +16,22 @@
> [...]
> +  swift,
>    wayland,
>    libxml2,
>    udevCheckHook,
>  }:
> +
> +let
> +  # syntax-highlighting is tagged Linux-only in nixpkgs but builds fine on macOS;

We're in Nixpkgs now; let's just change this. We can solve this problem here so we don't have to work around it. Please send a separate PR to add darwin support to kdePackages.syntax-highlighting.
