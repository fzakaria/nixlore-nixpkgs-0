From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.11] various: gnome-circle 2026-03-14 updates
Date: Fri, 03 Apr 2026 14:05:30 +0000
Message-ID: <504662.rc3033000444@nixpkgs.nixlore.dev>
In-Reply-To: <504662.rc3032936594@nixpkgs.nixlore.dev>
References: <504662@nixpkgs.nixlore.dev> <504662.rc3032936594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504662#discussion_r3033000444
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lorem/package.nix b/pkgs/by-name/lo/lorem/package.nix
> @@ -18,11 +18,12 @@
> [...]
>    src = fetchFromGitLab {
>      domain = "gitlab.gnome.org";
> -    owner = "World/design";
> +    group = "World";
> +    owner = "design";
>      repo = "lorem";
>      rev = finalAttrs.version;
>      hash = "sha256-q6gpxxNebf2G/lT5wWXT/lVp3zR8QLWB8/sdK+wLTJ8=";

Good catch!
