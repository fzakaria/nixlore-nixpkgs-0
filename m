From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Mon, 12 Oct 2026 20:38:46 +0000
Message-ID: <512785.rc4252125485@nixpkgs.nixlore.dev>
In-Reply-To: <512785.rc4251499352@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev> <512785.rc4251499352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#discussion_r4252125485
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/command-not-found/default.nix b/nixos/tests/command-not-found/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    let
> +      cfg = nodes.machine.programs.command-not-found;
> +    in
> +
> +    # Check auto-enable config priority.
> +    assert cfg.enable;
> +    assert !nodes.machineWithoutCommandNotFound.programs.command-not-found.enable;
> +    assert !nodes.machineMinimalProfile.programs.command-not-found.enable;

Good idea, thanks for the suggestion!
