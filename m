From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Fri, 08 Aug 2025 18:27:28 +0000
Message-ID: <429180.rc2263742807@nixpkgs.nixlore.dev>
In-Reply-To: <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev> <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180#discussion_r2263742807
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-y52AjmYrFTcTwd4QAcJzK5R9wwxUSlvnN3C2O/r5cHk=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/src/puppy_reinforcement";
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Anki add-on that encourages learners with pictures of cute puppies";
> +    homepage = "https://ankiweb.net/shared/info/1722658993";
> +    license = lib.licenses.agpl3Only;

It's 3 or later. See:  https://github.com/glutanimate/puppy-reinforcement/blob/36c88dfde9f2ff5983f46e6d9cf053ff6a7c8c7b/src/puppy_reinforcement/__init__.py#L9-L10
