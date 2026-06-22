From: "limeytexan" <limeytexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3: 1.0.9 -> 1.1.0
Date: Mon, 22 Jun 2026 18:18:00 +0000
Message-ID: <532611.rc3454494047@nixpkgs.nixlore.dev>
In-Reply-To: <532611.rc3427616603@nixpkgs.nixlore.dev>
References: <532611@nixpkgs.nixlore.dev> <532611.rc3427616603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532611#discussion_r3454494047
X-GitHub-Login: limeytexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3/package.nix b/pkgs/by-name/t3/t3/package.nix
> @@ -8,13 +8,14 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "flox";
>      repo = "t3";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-42T0qQ3zK1jTRU+gcBzEet5rHZ6QuknCbPdbGPNlETI=";
> +    hash = "sha256-49nmFvyA5HtX0rTqG4vrCdQPo78HMF7wIN4StItShB4=";
> +    postFetch = "rm -f $out/.flox/env/manifest.lock";
>    };

FTR I discussed with @ysndr and he was able to reproduce the error that I saw when including the lockfile in the `src` FOD. Resolving conversation.
