From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beammp-launcher: init at 2.7.0
Date: Tue, 23 Sep 2025 19:56:25 +0000
Message-ID: <439559.rc2373314747@nixpkgs.nixlore.dev>
In-Reply-To: <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
References: <439559@nixpkgs.nixlore.dev> <439559.patch.65f42173f170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439559#discussion_r2373314747
X-GitHub-Login: GaetanLepage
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

Does this executable have a `--version` feature? If so, could you add `versionCheckHook`?
See [here](https://github.com/NixOS/nixpkgs/blob/e926a627a5404d8b5419025c8fc3b00b07e1d3cb/pkgs/by-name/ru/ruff/package.nix#L75-L79) for an example.
