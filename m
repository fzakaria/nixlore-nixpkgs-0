From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Mon, 24 Nov 2025 16:55:17 +0000
Message-ID: <463237.rc2557054547@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542977988@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542977988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2557054547
X-GitHub-Login: aleclearmind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  msaClientID ? null,
> +  gamemodeSupport ? stdenv.hostPlatform.isLinux,
> +}:
> +let
> +  libnbtplusplus = fetchFromGitHub {
> +    owner = "Project-Tick";
> +    repo = "libnbtplusplus";
> +    rev = "23b955121b8217c1c348a9ed2483167a6f3ff4ad";

AFAIU they are the maintainer of the original project and could add a tag.
