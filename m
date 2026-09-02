From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] typescript: 5.9.3 -> 7.0.2
Date: Wed, 02 Sep 2026 18:49:42 +0000
Message-ID: <558890.rc3917533162@nixpkgs.nixlore.dev>
In-Reply-To: <558890.patch.9dfa70893ff1@nixpkgs.nixlore.dev>
References: <558890@nixpkgs.nixlore.dev> <558890.patch.9dfa70893ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558890#discussion_r3917533162
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
> @@ -9,30 +9,25 @@
> [...]
>    node-gyp,
>    nodejs,
>    pkg-config,
>    python3,
> -  typescript,
> +  typescript_5,
>    zip,
> -

Please keep the current coding style if the change is not related to this PR.
