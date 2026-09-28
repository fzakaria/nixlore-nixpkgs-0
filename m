From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common-updater-scripts: refactor
Date: Mon, 28 Sep 2026 13:21:06 +0000
Message-ID: <560016.rc4122618063@nixpkgs.nixlore.dev>
In-Reply-To: <560016.patch.d548c5f6969f@nixpkgs.nixlore.dev>
References: <560016@nixpkgs.nixlore.dev> <560016.patch.d548c5f6969f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560016#discussion_r4122618063
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts.nix b/pkgs/common-updater/scripts.nix
> @@ -1,55 +1,107 @@
> [...]
> +        coreutils
> +        diffutils
> +        git
> +        gnugrep
> +        gnused
> +        jq
> +        nix
> +        curl

Why was this added?
