From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdump: init at 0.1.1
Date: Sat, 02 May 2026 22:53:24 +0000
Message-ID: <514104.rc3177334044@nixpkgs.nixlore.dev>
In-Reply-To: <514104.rc3166414815@nixpkgs.nixlore.dev>
References: <514104@nixpkgs.nixlore.dev> <514104.rc3166414815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514104#discussion_r3177334044
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghdump/package.nix b/pkgs/by-name/gh/ghdump/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "ghdump";
> +  version = "0.1.1";
> +  __structuredAttrs = true;

Good to know!
