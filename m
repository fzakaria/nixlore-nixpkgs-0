From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:27:05 +0000
Message-ID: <556229.rc3847981070@nixpkgs.nixlore.dev>
In-Reply-To: <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.patch.4ade5a1a289c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3847981070
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    gnustep-back
> +  ];
> +
> +  env.DESTDIR = placeholder "out";
> +
> +  meta = {
> +    homepage = "https://github.com/gershwin-desktop/gershwin-system";
> +    description = "Gershwin Desktop configuration defaults and scaffolding files.";

Way better description, just no period at the end :)
In general i wouldn't for tiny things like this, but since there is a bigger above change, it can be done in the way!

see: https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
