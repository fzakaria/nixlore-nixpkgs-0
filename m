From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Fri, 14 Aug 2026 14:48:05 +0000
Message-ID: <545183.rc3784736505@nixpkgs.nixlore.dev>
In-Reply-To: <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.patch.d7674e2817bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3784736505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pumpkin/package.nix b/pkgs/by-name/pu/pumpkin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/Pumpkin-MC/Pumpkin/commit/f7d776051494f3e23a75fd22d717b6cc9cd1118b.patch";
> +      hash = "sha256-AcvvUud94hewUXglzLQRtH9a/t4LREiVFGP4+Sw7lUQ=";
> +    })
> +  ];
> +
> +  cargoHash = "sha256-5/h5WYJxZ25RSj1DJX4bb4tbiPfszscraojsBKrsyh8="; # "sha256-xLFfb6ufSw6M6GIMcfvGfVYwN8kccK4+ufwHjdrLJxI=";

```suggestion
  cargoHash = "sha256-5/h5WYJxZ25RSj1DJX4bb4tbiPfszscraojsBKrsyh8=";
```
