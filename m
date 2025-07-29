From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Tue, 29 Jul 2025 03:51:43 +0000
Message-ID: <429180.rc2238359506@nixpkgs.nixlore.dev>
In-Reply-To: <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev> <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180#discussion_r2238359506
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-y52AjmYrFTcTwd4QAcJzK5R9wwxUSlvnN3C2O/r5cHk=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/src/puppy_reinforcement";
> +  meta = {
> +    description = ''
> +      An add-on for the spaced-repetition flashcard app Anki that encourages learners with pictures of cute puppies, following the principles of intermittent positive reinforcement.
> +    '';

make this one line and conform to standards
