From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] x{init,input,wd,kbcomp}: migrate to pkgs/by-name && xorg.{libXtrap,xtrap}: drop
Date: Sat, 10 Jan 2026 00:41:01 +0000
Message-ID: <470439.rc2678018097@nixpkgs.nixlore.dev>
In-Reply-To: <470439.rc2677953740@nixpkgs.nixlore.dev>
References: <470439@nixpkgs.nixlore.dev> <470439.rc2677953740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470439#discussion_r2678018097
X-GitHub-Login: quantenzitrone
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

tbh i just did this so i could copy if for every xorg package without changing lots of strings every time
