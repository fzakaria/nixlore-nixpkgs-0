From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Tue, 19 May 2026 16:13:48 +0000
Message-ID: <453557.rc3267815255@nixpkgs.nixlore.dev>
In-Reply-To: <453557.rc3255526158@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.rc3255526158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r3267815255
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/account-utils/package.nix b/pkgs/by-name/ac/account-utils/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    changelog = "https://github.com/thkukuk/account-utils/releases/tag/${finalAttrs.src.tag}";
> +    license =
> +      with lib.licenses;
> +      OR [
> +        gpl2Only
> +        lgpl21Only
> +        bsd2
> +      ];

(This should be an `AND`, not `OR`, by the way, because there are files exclusively licensed with each of these licences, and you need all of them for the complete package. `OR` would be if every file had the same `GPL-2.0-or-later OR …`.)
