From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-primehack: 1.0.8 -> 1.0.9
Date: Tue, 20 Oct 2026 11:54:06 +0000
Message-ID: <576258.rc4324627568@nixpkgs.nixlore.dev>
In-Reply-To: <576258.rc4324585189@nixpkgs.nixlore.dev>
References: <576258@nixpkgs.nixlore.dev> <576258.rc4324585189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576258#discussion_r4324627568
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
> @@ -1,182 +1,78 @@
> [...]
> +      repo = "dolphin";
> +      tag = finalAttrs.version;
> +      hash = "sha256-SLTsDHDhBa1d5XOxQRNKBiBpIIntir9D4rhQtQz4w44=";
> +      fetchSubmodules = true;
> +      leaveDotGit = true;
> +      postFetch = ''
> +        pushd $out
> +        git rev-parse HEAD 2>/dev/null >$out/COMMIT

also copied over from dolphin, I don't know why they do it this way
