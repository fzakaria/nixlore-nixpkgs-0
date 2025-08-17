From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] jol: init at 0.17
Date: Sun, 17 Aug 2025 10:21:12 +0000
Message-ID: <434304.rc2280819548@nixpkgs.nixlore.dev>
In-Reply-To: <434304.rc2280584062@nixpkgs.nixlore.dev>
References: <434304@nixpkgs.nixlore.dev> <434304.rc2280584062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434304#discussion_r2280819548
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

Not yet, will have to take a look at its history
