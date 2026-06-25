From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Thu, 25 Jun 2026 08:38:05 +0000
Message-ID: <534821.rc3473004092@nixpkgs.nixlore.dev>
In-Reply-To: <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.patch.adca85a3cf9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3473004092
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260625083805.mFhB45cMM6G_x5ndEQHgmmS-IL0-BZbYyAbEyCumW80@z>

> diff --git a/pkgs/by-name/be/bezel/package.nix b/pkgs/by-name/be/bezel/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      dispatches shell commands based on directional swipes or taps
> +      along the edges (zones) of your trackpad.
> +    '';
> +    changelog = "https://github.com/Indra55/bezel/releases/tag/${finalAttrs.src.tag}";
> +    homepage = "https://github.com/Indra55/bezel";
> +    license = lib.licenses.gpl3Plus;
> +    mainProgram = "bezel";
> +    maintainers = with lib.maintainers; [ yiyu ];

> @Diax170 Would you like to be added as a maintainer for the bezel package and modules?

Wow, thanks! Yes, please add me as a maintainer
