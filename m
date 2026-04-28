From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retoc: init at 0.1.5
Date: Tue, 28 Apr 2026 23:56:27 +0000
Message-ID: <513969.rc3157894033@nixpkgs.nixlore.dev>
In-Reply-To: <513969.patch.1bce611e9ab3@nixpkgs.nixlore.dev>
References: <513969@nixpkgs.nixlore.dev> <513969.patch.1bce611e9ab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513969#discussion_r3157894033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/retoc/package.nix b/pkgs/by-name/re/retoc/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-rpDBDViype47oIPfTwlsjRlF9rLDIu3NSGGV46YP8jQ=";
> +  };
> +
> +  cargoHash = "sha256-jevIk0XXQbGMA8M94tti8UuXlpcjagpcPCB7PXKewLE=";
> +
> +  oodleLib = fetchurl {
> +    url = "https://github.com/WorkingRobot/OodleUE/raw/refs/heads/main/Engine/Source/Programs/Shared/EpicGames.Oodle/Sdk/2.9.10/linux/lib/liboo2corelinux64.so.9";

Please pin a tag or commit
