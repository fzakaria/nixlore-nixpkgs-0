From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slsk-batchdl: init at 2.4.7
Date: Fri, 22 Aug 2025 04:09:21 +0000
Message-ID: <429199.rc2292641520@nixpkgs.nixlore.dev>
In-Reply-To: <429199.patch.c632f2a28bc2@nixpkgs.nixlore.dev>
References: <429199@nixpkgs.nixlore.dev> <429199.patch.c632f2a28bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429199#discussion_r2292641520
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slsk-batchdl/package.nix b/pkgs/by-name/sl/slsk-batchdl/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/fiso64/slsk-batchdl";
> +    description = "Advanced download tool for Soulseek";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = [
> +      lib.maintainers._9999years
> +    ];
> +    mainProgram = "sldl";

maybe should have `platforms = lib.platforms.unix` or `platforms = dotnet.meta.platforms` but idk, nobody's building nixpkgs on windows.
