From: "Tombert" <Tombert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] commandbox: init at 6.2.1
Date: Tue, 09 Dec 2025 01:53:08 +0000
Message-ID: <468885.rc2600768579@nixpkgs.nixlore.dev>
In-Reply-To: <468885.rc2600740814@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev> <468885.rc2600740814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885#discussion_r2600768579
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    wrapProgram $out/bin/box \
> +      --prefix PATH : ${jdk11_headless}/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "CommandBox CFML CLI, package manager, and embedded CFML server";

Done.
