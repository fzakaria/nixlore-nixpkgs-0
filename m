From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] run0-sudo-shim: init at 1.3.1
Date: Fri, 12 Jun 2026 15:26:41 +0000
Message-ID: <531037.rc3404433751@nixpkgs.nixlore.dev>
In-Reply-To: <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
References: <531037@nixpkgs.nixlore.dev> <531037.patch.0f33c86ea293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531037#discussion_r3404433751
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/run0-sudo-shim/package.nix b/pkgs/by-name/ru/run0-sudo-shim/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    description = "Shim for the sudo command that utilizes run0";
> +    changelog = "https://github.com/LordGrimmauld/run0-sudo-shim/releases/tag/${finalAttrs.version}";
> +    mainProgram = "sudo";
> +    license = lib.licenses.bsd3ClauseTso;
> +    maintainers = with lib.maintainers; [
> +      zimward
> +      kuflierl
> +    ];

```suggestion
    maintainers = with lib.maintainers; [
      zimward
      kuflierl
      grimmauld
    ];
```
Feel free to add me too. I don't plan to self-merge changes to it due to conflict of interest concerns, but i do want to be notified about problems. There isn't a good way to denote that, but a maintainer entry would still be helpful i think.
