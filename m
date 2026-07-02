From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iocaine: 2.5.1 -> 3.5.1; nixos/iocaine: init module
Date: Thu, 02 Jul 2026 22:21:16 +0000
Message-ID: <527821.rc3516396133@nixpkgs.nixlore.dev>
In-Reply-To: <527821.rc3435400936@nixpkgs.nixlore.dev>
References: <527821@nixpkgs.nixlore.dev> <527821.rc3435400936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527821#discussion_r3516396133
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine/generic.nix b/pkgs/by-name/io/iocaine/generic.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Deadliest poison known to AI";
> +    homepage = "https://iocaine.madhouse-project.org/";
> +    changelog = "https://git.madhouse-project.org/iocaine/iocaine/src/tag/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sugar700 ];
> +    mainProgram = "iocaine";
> +    # Lacking OS access to fix, and upstream doesn't support macOS.
> +    broken = stdenv.hostPlatform.isDarwin;

alright, I'll investigate that later on when I have some time
