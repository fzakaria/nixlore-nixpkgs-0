From: "rstefanic" <rstefanic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: Fix arm64-apple-darwin builds
Date: Tue, 29 Jul 2025 15:00:25 +0000
Message-ID: <429353.rc2240148296@nixpkgs.nixlore.dev>
In-Reply-To: <429353.rc2240108788@nixpkgs.nixlore.dev>
References: <429353@nixpkgs.nixlore.dev> <429353.rc2240108788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429353#discussion_r2240148296
X-GitHub-Login: rstefanic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -5,6 +5,7 @@
>    makeBinaryWrapper,
>    which,
>    nix-update-script,
> +  system ? builtins.currentSystem,

I've removed it, but why would it break on flake evaluation?
