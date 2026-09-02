From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-required-mounts: Gracefully exit when derivation is absent
Date: Wed, 02 Sep 2026 11:57:11 +0000
Message-ID: <559053.rc3913808965@nixpkgs.nixlore.dev>
In-Reply-To: <559053.patch.1e19ae474202@nixpkgs.nixlore.dev>
References: <559053@nixpkgs.nixlore.dev> <559053.patch.1e19ae474202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559053#discussion_r3913808965
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-required-mounts/eval-test.nix b/pkgs/by-name/ni/nix-required-mounts/eval-test.nix
> @@ -11,6 +11,7 @@ let
>        presets.nvidia-gpu.enable = true;
>      };
>      fileSystems."/".device = "/dev/null";
> +    fileSystems."/".fsType = "none";

Huh why this one?
