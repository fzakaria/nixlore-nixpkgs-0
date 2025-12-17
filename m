From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwq: init at 0.1.1
Date: Wed, 17 Dec 2025 15:29:05 +0000
Message-ID: <465521.rc2627522983@nixpkgs.nixlore.dev>
In-Reply-To: <465521.rc2627428023@nixpkgs.nixlore.dev>
References: <465521@nixpkgs.nixlore.dev> <465521.rc2627428023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465521#discussion_r2627522983
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          git
> +          tmux
> +        ]
> +      }
> +
> +    export HOME=$TMPDIR

Use `writableTmpDirAsHomeHook` instead
