From: "GBHU753" <GBHU753@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vicinae: add darwin support
Date: Tue, 28 Jul 2026 13:06:25 +0000
Message-ID: <546651.rc3665727315@nixpkgs.nixlore.dev>
In-Reply-To: <546651.rc3665477119@nixpkgs.nixlore.dev>
References: <546651@nixpkgs.nixlore.dev> <546651.rc3665477119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546651#discussion_r3665727315
X-GitHub-Login: GBHU753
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

I've opened the PR for this I will tag you once it's complete
