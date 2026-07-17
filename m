From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npc: init at 1.0.0
Date: Fri, 17 Jul 2026 18:22:06 +0000
Message-ID: <543008.rc3605290813@nixpkgs.nixlore.dev>
In-Reply-To: <543008.rc3605174005@nixpkgs.nixlore.dev>
References: <543008@nixpkgs.nixlore.dev> <543008.rc3605174005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543008#discussion_r3605290813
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

I spotted that; I'd assumed (perhaps naively) that the bug was at least rare, so it'd be fine to just live with it until it gets fixed in the Git source code.

That said, I rather expect submitting Jonathan Tan's one-line patch as a properly formatted patch to the Git mailing list would get it accepted. And once there's a patch on the mailing list, regardless of whether it's accepted or not, I think it'd be reasonable to add it to the Nixpkgs Git package.
