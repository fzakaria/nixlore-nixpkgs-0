From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rosbags: add missing safelz4 dependency on python >=3.14
Date: Wed, 21 Jan 2026 20:29:06 +0000
Message-ID: <477020.rc2714230772@nixpkgs.nixlore.dev>
In-Reply-To: <477020.rc2713344735@nixpkgs.nixlore.dev>
References: <477020@nixpkgs.nixlore.dev> <477020.rc2713344735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477020#discussion_r2714230772
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/safelz4/default.nix b/pkgs/development/python-modules/safelz4/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  build-system = [
> +    cargo
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    rustc
> +  ];
> +
> +  nativeCkeckInputs = [

Wow, I had to read that diff 3 times to find the typo. Thanks !
