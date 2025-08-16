From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] jol: init at 0.17
Date: Sat, 16 Aug 2025 20:27:37 +0000
Message-ID: <434304.rc2280584746@nixpkgs.nixlore.dev>
In-Reply-To: <434304.rc2280584062@nixpkgs.nixlore.dev>
References: <434304@nixpkgs.nixlore.dev> <434304.rc2280584062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434304#discussion_r2280584746
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/jol/package.nix b/pkgs/by-name/jo/jol/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +      binaryBytecode
> +    ];
> +    mainProgram = "jol-cli";
> +    maintainers = with lib.maintainers; [
> +      debling
> +      progrm_jarvis
> +    ];
> +    inherit (jre_minimal.meta) platforms;

> I guess the best option here is to wait for the backport of changes to `jre_minimal`

Do you know which PR(s) need backporting?

The alternative would be to explicitly declare the relevant platforms here.
