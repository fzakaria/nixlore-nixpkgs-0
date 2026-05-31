From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutils: init at 1.15
Date: Sun, 31 May 2026 00:57:33 +0000
Message-ID: <446428.rc3329537892@nixpkgs.nixlore.dev>
In-Reply-To: <446428.patch.e3f8a0f73114@nixpkgs.nixlore.dev>
References: <446428@nixpkgs.nixlore.dev> <446428.patch.e3f8a0f73114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446428#discussion_r3329537892
X-GitHub-Login: iamanaws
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

1.16 is out if you would like to bump
