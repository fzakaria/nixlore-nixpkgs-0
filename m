From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{init,input,wd,kbcomp}: migrate to pkgs/by-name && xorg.{libXtrap,xtrap}: drop
Date: Sat, 10 Jan 2026 00:49:18 +0000
Message-ID: <470439.rc2678025250@nixpkgs.nixlore.dev>
In-Reply-To: <470439.rc2677953740@nixpkgs.nixlore.dev>
References: <470439@nixpkgs.nixlore.dev> <470439.rc2677953740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470439#discussion_r2678025250
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xinit/package.nix b/pkgs/by-name/xi/xinit/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  version = "1.4.4";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    group = "xorg";
> +    owner = "app";
> +    repo = finalAttrs.pname;
> +    tag = "${finalAttrs.pname}-${finalAttrs.version}";

We have a whole tracking issue just to remove them #277994
