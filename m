From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hail: init at 0.2.2
Date: Thu, 07 Aug 2025 05:10:12 +0000
Message-ID: <430819.rc2259064976@nixpkgs.nixlore.dev>
In-Reply-To: <430819.rc2255748506@nixpkgs.nixlore.dev>
References: <430819@nixpkgs.nixlore.dev> <430819.rc2255748506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430819#discussion_r2259064976
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hail/package.nix b/pkgs/by-name/ha/hail/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Minimal speedrun timer";
> +    homepage = "https://codeberg.org/periwinkle/hail";
> +    changelog = "https://codeberg.org/periwinkle/hail/releases/tag/${finalAttrs.src.tag}";

Sorry, is this currently required?   I see pretty conflicting opinions in the issue comments.
