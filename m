From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roots: init at 0.4.1
Date: Thu, 30 Apr 2026 04:40:23 +0000
Message-ID: <514745.rc3165668386@nixpkgs.nixlore.dev>
In-Reply-To: <514745.patch.b99af4759058@nixpkgs.nixlore.dev>
References: <514745@nixpkgs.nixlore.dev> <514745.patch.b99af4759058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514745#discussion_r3165668386
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roots/package.nix b/pkgs/by-name/ro/roots/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  vendorHash = "sha256-uxcT5VzlTCxxnx09p13mot0wVbbas/otoHdg7QSDt4E=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/k1LoW/roots/version.Version=${finalAttrs.version}"
> +  ];
> +

can you add a versionCheckHook? https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/versionCheckHook.section.md
