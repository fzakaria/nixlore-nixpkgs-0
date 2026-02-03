From: "SymphonySimper" <SymphonySimper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-agent: 0.3.2-unstable-2024-11-16 -> 0.4.3
Date: Tue, 03 Feb 2026 06:52:34 +0000
Message-ID: <468087.rc2757498090@nixpkgs.nixlore.dev>
In-Reply-To: <468087.rc2756180585@nixpkgs.nixlore.dev>
References: <468087@nixpkgs.nixlore.dev> <468087.rc2756180585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468087#discussion_r2757498090
X-GitHub-Login: SymphonySimper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
> @@ -2,37 +2,19 @@
> [...]
> -    freetype
> -  ];
> -
> -  checkFlags = [
> -    # All tests fail due to unavailable bindings
> -    "--skip=figma-agent-freetype-sys"
> -  ];
> +  cargoHash = "sha256-KmoTsriLnYvEI+yOOV9sLQ6qPRKqYRDzaYj7Kp72sP0=";

The cli doesn't support any kind of arguments. So there is no way to check the version.
