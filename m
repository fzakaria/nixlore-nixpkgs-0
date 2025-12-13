From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iocaine_3: init at 3.0.1
Date: Sat, 13 Dec 2025 23:40:18 +0000
Message-ID: <470420.rc2616597034@nixpkgs.nixlore.dev>
In-Reply-To: <470420.rc2616361103@nixpkgs.nixlore.dev>
References: <470420@nixpkgs.nixlore.dev> <470420.rc2616361103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470420#discussion_r2616597034
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iocaine_3/package.nix b/pkgs/by-name/io/iocaine_3/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    description = "Deadliest poison known to AI";
> +    homepage = "https://iocaine.madhouse-project.org/";
> +    changelog = "https://git.madhouse-project.org/iocaine/iocaine/src/tag/${src.tag}/CHANGELOG.md";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ sugar700 ];
> +    mainProgram = "iocaine";
> +    # Lacking OS access to fix, and upstream doesn't support macOS.
> +    broken = stdenv.hostPlatform.isDarwin;

iocaine 2 didn't work: https://github.com/NixOS/nixpkgs/pull/441137

But if you say that you managed to build it on macOS, then I will remove this.
