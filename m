From: "kabiroberai" <kabiroberai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xtool: init at 1.24.0
Date: Thu, 22 Oct 2026 23:34:15 +0000
Message-ID: <548520.rc4354628724@nixpkgs.nixlore.dev>
In-Reply-To: <548520@nixpkgs.nixlore.dev>
References: <548520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548520#discussion_r4354628724
X-GitHub-Login: kabiroberai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xadi/package.nix b/pkgs/by-name/xa/xadi/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  xtool,
> +}:
> +
> +let
> +  buildScript = if stdenv.hostPlatform.isDarwin then "macOS/build.sh" else "Linux/build.sh";
> +in
> +buildDubPackage (finalAttrs: {
> +  pname = "xadi";

@ap-1 btw xadi is no longer useful, Apple doesn't accept the (Android-identifying) Anisette Data headers that it generates anymore so I dropped it in xtool 1.23.0
