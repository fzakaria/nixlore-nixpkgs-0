From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gershwin-system: init at 0-unstable-2026-08-19
Date: Mon, 24 Aug 2026 22:44:55 +0000
Message-ID: <556229.rc3848077523@nixpkgs.nixlore.dev>
In-Reply-To: <556229.rc3848048024@nixpkgs.nixlore.dev>
References: <556229@nixpkgs.nixlore.dev> <556229.rc3848048024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556229#discussion_r3848077523
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    wrapGNUstepAppsHook
> +  ];
> +
> +  buildInputs = [
> +    gnustep-back
> +  ];

Huh... You're right. Cool, I'll pull out the build inputs. Sharp eye!
