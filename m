From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: Do not rebuild Navidrome when using plugins, to plugin selector
Date: Tue, 13 Oct 2026 20:52:49 +0000
Message-ID: <570661.rc4263895646@nixpkgs.nixlore.dev>
In-Reply-To: <570661.rc4263724214@nixpkgs.nixlore.dev>
References: <570661@nixpkgs.nixlore.dev> <570661.rc4263724214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570661#discussion_r4263895646
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome-unwrapped/package.nix b/pkgs/by-name/na/navidrome-unwrapped/package.nix
> @@ -0,0 +1,119 @@
> [...]
> +
> +  excludedPackages = [
> +    "plugins"
> +  ];
> +
> +  ldflags = [
> +    "-X"
> +    "github.com/navidrome/navidrome/consts.gitSha=${finalAttrs.src.rev}"

I remember talking to folks about Go ldflags and whether it is something to care about. I do not remember if there was any conclusion.
