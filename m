From: "wenbin-liu" <wenbin-liu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add packages for seadrive-fuse, seadrive-gui
Date: Mon, 08 Dec 2025 13:01:24 +0000
Message-ID: <468353.rc2598556236@nixpkgs.nixlore.dev>
In-Reply-To: <468353.rc2597572059@nixpkgs.nixlore.dev>
References: <468353@nixpkgs.nixlore.dev> <468353.rc2597572059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468353#discussion_r2598556236
X-GitHub-Login: wenbin-liu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seadrive-gui/package.nix b/pkgs/by-name/se/seadrive-gui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seadrive-gui";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-TAmLHoJmFZyGa0wMBBPBWYOOdBCiMBdVfrIBTCZ8Sig=";
> +  };
> +
> +  # Use plain signature for target_link_libraries

Yes this is mainly for fixing modernization of cmake. I don't think it worth an update to upstream since this forces them to update their toolchains which may not be what they want
