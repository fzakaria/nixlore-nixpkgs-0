From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 03:53:49 +0000
Message-ID: <534821.rc3479035731@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3473004092@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3473004092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3479035731
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

> If you also gave me write access I could help you edit this module and you could verify it then

I've added you as a collaborator.  Please check your email for the invite.
