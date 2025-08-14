From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ankiAddons.puppy-reinforcement: init at 1.1.1
Date: Thu, 14 Aug 2025 19:22:10 +0000
Message-ID: <429180.rc2277528527@nixpkgs.nixlore.dev>
In-Reply-To: <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
References: <429180@nixpkgs.nixlore.dev> <429180.patch.1553eb90fddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429180#discussion_r2277528527
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/addons/puppy-reinforcement/default.nix b/pkgs/games/anki/addons/puppy-reinforcement/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "puppy-reinforcement";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-y52AjmYrFTcTwd4QAcJzK5R9wwxUSlvnN3C2O/r5cHk=";
> +  };
> +  sourceRoot = "${finalAttrs.src.name}/src/puppy_reinforcement";
> +  passthru.updateScript = nix-update-script { };
> +  meta = {
> +    description = "Anki add-on that encourages learners with pictures of cute puppies";

```suggestion
    description = "Encourage learners with pictures of cute puppies";
```

It's under `ankiAddons`, so we already know that it's an Anki add-on.
