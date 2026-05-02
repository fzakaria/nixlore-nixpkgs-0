From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: 5.4.9.0 -> 5.5.0.0
Date: Sat, 02 May 2026 18:49:48 +0000
Message-ID: <506438.rc3177072596@nixpkgs.nixlore.dev>
In-Reply-To: <506438.rc3177060982@nixpkgs.nixlore.dev>
References: <506438@nixpkgs.nixlore.dev> <506438.rc3177060982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506438#discussion_r3177072596
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gridcoin-research/package.nix b/pkgs/by-name/gr/gridcoin-research/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      issuing money and contributing to scientific research are carried out collectively by the network
> +    '';
> +    homepage = "https://gridcoin.us/";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gigglesquid ];
> +    platforms = lib.platforms.linux;
> +    changelog = "https://github.com/gridcoin-community/Gridcoin-Research/releases/tag/${finalAttrs.src.tag}";
> +    mainProgram = if withGui then "gridcoin-research" else "gridcoin-researchd";

You're right, corrected
