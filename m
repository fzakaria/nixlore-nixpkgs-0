From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-lovelace-modules.kiosk-mode: init at 10.0.1
Date: Wed, 25 Feb 2026 21:39:43 +0000
Message-ID: <494146.rc2855648683@nixpkgs.nixlore.dev>
In-Reply-To: <494146.patch.1cd129ecaefd@nixpkgs.nixlore.dev>
References: <494146@nixpkgs.nixlore.dev> <494146.patch.1cd129ecaefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494146#discussion_r2855648683
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/kiosk-mode/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    mkdir -p "$out"
> +    cp dist/* "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.entrypoint = "kiosk-mode.js";

```suggestion
```

Not required if the entrypoint filename matches the `${pname}.js`.
