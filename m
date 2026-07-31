From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratspeak: init at 1.0.25
Date: Fri, 31 Jul 2026 15:40:47 +0000
Message-ID: <547494.rc3691577555@nixpkgs.nixlore.dev>
In-Reply-To: <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
References: <547494@nixpkgs.nixlore.dev> <547494.patch.7490ec4ea4e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547494#discussion_r3691577555
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratspeak/package.nix b/pkgs/by-name/ra/ratspeak/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    description = "Reticulum and LXMF client with messaging, file sharing, voice calls and LoRa support";
> +    homepage = "https://github.com/ratspeak/Ratspeak";
> +    changelog = "https://github.com/ratspeak/Ratspeak/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = [ ];

Missing maintainer here. Please add yourself.
