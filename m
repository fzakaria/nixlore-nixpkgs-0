From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] jol: init at 0.17
Date: Sat, 23 Aug 2025 14:04:38 +0000
Message-ID: <434304.rc2296088730@nixpkgs.nixlore.dev>
In-Reply-To: <434304.rc2280584062@nixpkgs.nixlore.dev>
References: <434304@nixpkgs.nixlore.dev> <434304.rc2280584062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434304#discussion_r2296088730
X-GitHub-Login: JarvisCraft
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

This one it is: 73661d9fb41c06ea7399eeb08972bf9792997b0b
