From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonshine: init at 0.13.5
Date: Thu, 23 Jul 2026 22:19:33 +0000
Message-ID: <544596.rc3641736879@nixpkgs.nixlore.dev>
In-Reply-To: <544596.rc3638675369@nixpkgs.nixlore.dev>
References: <544596@nixpkgs.nixlore.dev> <544596.rc3638675369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544596#discussion_r3641736879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moonshine/package.nix b/pkgs/by-name/mo/moonshine/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  versionCheckHook,
> +  vulkan-loader,
> +  wayland,
> +}:
> +
> +let
> +  # Fetch the C++ sources of inputtino explicitly since the inputtino-sys crate requires them to be present.
> +  # Revision matches Cargo.lock

fine for me for the moment :)
