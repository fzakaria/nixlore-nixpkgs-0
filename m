From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] objfw: 1.3.2 -> 1.4.1; add an option for ssl support; enable darwin
Date: Wed, 17 Sep 2025 07:45:12 +0000
Message-ID: <441043.rc2354625595@nixpkgs.nixlore.dev>
In-Reply-To: <441043.rc2353046306@nixpkgs.nixlore.dev>
References: <441043@nixpkgs.nixlore.dev> <441043.rc2353046306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441043#discussion_r2354625595
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
> @@ -3,20 +3,22 @@
>    autogen,
>    automake,
>    clangStdenv,
> -  fetchfossil,
> +  fetchFromGitea,

Yes, I looked for a forgejo fetcher in the nix stdlib, and there is none for now. It seems that the gitea fetcher is currently the standard approach in this case
