From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Mon, 08 Sep 2025 20:41:22 +0000
Message-ID: <440557.rc2331330240@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2331330240
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +        # Validate desktop entry
> +        desktop-file-validate $out/share/applications/edhm-ui.desktop
> +
> +        runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Elite Dangerous HUD Mod Manager - A tool for managing HUD modifications in Elite Dangerous";

Please follow the description guidelines.
