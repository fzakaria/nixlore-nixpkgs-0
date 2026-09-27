From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuvio: init at 0.1.25-alpha
Date: Sun, 27 Sep 2026 14:31:39 +0000
Message-ID: <563138.rc4115712109@nixpkgs.nixlore.dev>
In-Reply-To: <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
References: <563138@nixpkgs.nixlore.dev> <563138.patch.6c250f6d7f39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563138#discussion_r4115712109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nuvio/package.nix b/pkgs/by-name/nu/nuvio/package.nix
> @@ -0,0 +1,189 @@
> [...]
> +    # launcher derives its .cfg name from its own file name — link it back.
> +    ln -s $out/lib/app/Nuvio.cfg $out/lib/app/.Nuvio-wrapped.cfg
> +
> +    runHook postInstall
> +  '';
> +
> +  # Player libraries unpack from jars at runtime, so only the wrapper env reaches them.
> +  # Host NVIDIA libs for NVDEC come via /run/opengl-driver/lib (katago/zenith).

```suggestion
```
