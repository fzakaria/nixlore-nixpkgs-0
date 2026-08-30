From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutils: init at 1.15
Date: Sun, 30 Aug 2026 09:53:49 +0000
Message-ID: <446428.rc3889038439@nixpkgs.nixlore.dev>
In-Reply-To: <446428.rc3329537892@nixpkgs.nixlore.dev>
References: <446428@nixpkgs.nixlore.dev> <446428.rc3329537892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446428#discussion_r3889038439
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zutils/package.nix b/pkgs/by-name/zu/zutils/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nix-update-script,
> +  testers,
> +  versionCheckHook,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "zutils";
> +  version = "1.15";

nah i dont want, nixos people dont care
