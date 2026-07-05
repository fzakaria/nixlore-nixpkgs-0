From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stardust-xr-*: <many> -> 0.51.1 & various improvements
Date: Sun, 05 Jul 2026 09:24:46 +0000
Message-ID: <457027.rc3524622277@nixpkgs.nixlore.dev>
In-Reply-To: <457027.patch.85bd5348a6de@nixpkgs.nixlore.dev>
References: <457027@nixpkgs.nixlore.dev> <457027.patch.85bd5348a6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457027#discussion_r3524622277
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeCheckInputs = [
> +    versionCheckHook
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "TODO";

todo! :D
