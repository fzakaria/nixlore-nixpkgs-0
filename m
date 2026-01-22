From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use native distribution
Date: Thu, 22 Jan 2026 09:55:46 +0000
Message-ID: <482591.rc2716157371@nixpkgs.nixlore.dev>
In-Reply-To: <482591.patch.9fd94165ec6c@nixpkgs.nixlore.dev>
References: <482591@nixpkgs.nixlore.dev> <482591.patch.9fd94165ec6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482591#discussion_r2716157371
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -5,54 +5,58 @@
> [...]
>        --prefix PATH : ${
>          lib.makeBinPath (
> -          [
> -            # claude-code uses [node-tree-kill](https://github.com/pkrumins/node-tree-kill) which requires procps's pgrep(darwin) or ps(linux)
> -            procps
> -          ]
> -          # the following packages are required for the sandbox to work (Linux only)
> +          [ procps ]

I'd keep the original comments here and below.
