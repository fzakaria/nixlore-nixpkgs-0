From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Fri, 08 Aug 2025 18:35:49 +0000
Message-ID: <429180.rc2263755764@nixpkgs.nixlore.dev>
In-Reply-To: <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev> <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180#discussion_r2263755764
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "puppy-reinforcement";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-y52AjmYrFTcTwd4QAcJzK5R9wwxUSlvnN3C2O/r5cHk=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/src/puppy_reinforcement";
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Anki add-on that encourages learners with pictures of cute puppies";

Would be good to add a `longDescription` that mentions what can be configured with `withConfig`. This addon provides a reference at https://github.com/glutanimate/puppy-reinforcement/blob/main/src/puppy_reinforcement/config.md (the link can be specific to the add-on version with `https://github.com/glutanimate/puppy-reinforcement/blob/v${finalAttrs.version}/src/puppy_reinforcement/config.md`).
