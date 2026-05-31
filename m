From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ale-py: 0.11.2 -> 0.12.0
Date: Sun, 31 May 2026 20:31:09 +0000
Message-ID: <525768.rc3330887830@nixpkgs.nixlore.dev>
In-Reply-To: <525768.patch.5001e038ac26@nixpkgs.nixlore.dev>
References: <525768@nixpkgs.nixlore.dev> <525768.patch.5001e038ac26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525768#discussion_r3330887830
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
> @@ -7,116 +7,102 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Farama-Foundation";
>      repo = "Arcade-Learning-Environment";
> -    tag = "v${version}";
> -    hash = "sha256-4IkjW8HX21uBEHFtb3qETxco6FfDMgLbG1BDHWwvn58=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-xVSruXqh61ElvMtWQq+zB7GCpgYhxtpfiEKO3HaLMZc=";

error: hash mismatch in fixed-output derivation '/nix/store/5586cgbplphq6yf7zi17y0f0lmj17jww-source.drv':
         specified: sha256-xVSruXqh61ElvMtWQq+zB7GCpgYhxtpfiEKO3HaLMZc=
            got:    sha256-hFbreHk0i4h+JOyvDYcNX3TmwgvxNC5U0l5Xrqqz1zQ=
error: Cannot build '/nix/store/ai0pyrcvy9k2pyzmvl6bg81gqmq3njyv-python3.13-ale-py-0.12.0.drv'.
       Reason: 1 dependency failed.
