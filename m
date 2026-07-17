From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 20:26:37 +0000
Message-ID: <543008.rc3605948147@nixpkgs.nixlore.dev>
In-Reply-To: <543008.rc3605174005@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.rc3605174005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605948147
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npc/package.nix b/pkgs/by-name/np/npc/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-qtm3Sdn8V5if0UPYTXlJiCiti+LQFXzZ6PbB9YS85tI=";
> +  };
> +
> +  cargoHash = "sha256-QW4CaseTLYNvOiMC4DctFnTfXaww/uXFd+zIpLrKbJ0=";
> +
> +  env = {
> +    NPC_REV = finalAttrs.src.rev;
> +    GIT_BIN = lib.getExe git;

And as a slightly different datapoint: I just rebuilt a couple of my machines using `npc` from your flake, but [with both nixpkgs and nixpkgs-git pinned to a recent nixpkgs-unstable](https://github.com/me-and/nixcfg/commit/af6039a49eb58dabcf8838e359e1aea11a652900). Twenty runs of `npc fetch` on two different systems and I didn't see anything untoward.
