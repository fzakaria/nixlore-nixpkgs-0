From: "Andy3153" <Andy3153@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Sun, 05 Oct 2025 11:41:53 +0000
Message-ID: <439559.rc2404442511@nixpkgs.nixlore.dev>
In-Reply-To: <439559.rc2373314747@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.rc2373314747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2404442511
X-GitHub-Login: Andy3153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beammp-launcher/package.nix b/pkgs/by-name/be/beammp-launcher/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Launcher for the BeamMP mod for BeamNG.drive";
> +    homepage = "https://github.com/BeamMP/BeamMP-Launcher";
> +    license = lib.licenses.agpl3Only;
> +    mainProgram = "BeamMP-Launcher";

@GaetanLepage No, it does not. It's a very weird CLI program, if you compare it to how CLI programs are usually made in *NIX systems.
