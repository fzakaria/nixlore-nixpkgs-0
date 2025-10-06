From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ntrviewer-hr: init at 0.3.5.6
Date: Mon, 06 Oct 2025 19:42:41 +0000
Message-ID: <440787.rc2408193338@nixpkgs.nixlore.dev>
In-Reply-To: <440787.patch.79776597f666@nixpkgs.nixlore.dev>
References: <440787@nixpkgs.nixlore.dev> <440787.patch.79776597f666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440787#discussion_r2408193338
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntrviewer-hr/package.nix b/pkgs/by-name/nt/ntrviewer-hr/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    cp -R ${slang_shader_location}/anti-aliasing $out/bin/slang-shaders/
> +    cp -R ${slang_shader_location}/edge-smoothing $out/bin/slang-shaders/
> +    cp -R ${slang_shader_location}/interpolation $out/bin/slang-shaders/
> +    cp -R ${slang_shader_location}/pixel-art-scaling $out/bin/slang-shaders/
> +    cp -R ${slang_shader_location}/stock.slang $out/bin/slang-shaders/
> +    runHook postInstall
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script { };

```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates
