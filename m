From: "arikgrahl" <arikgrahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkdns: init at 0.7.1
Date: Tue, 20 Oct 2026 12:45:38 +0000
Message-ID: <471386.rc4325066279@nixpkgs.nixlore.dev>
In-Reply-To: <471386.rc4323438002@nixpkgs.nixlore.dev>
References: <471386@nixpkgs.nixlore.dev> <471386.rc4323438002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471386#discussion_r4325066279
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkdns/package.nix b/pkgs/by-name/pk/pkdns/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  rustPlatform,
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "pkdns";
> +  version = "0.7.1";
> +

Thanks for the hint, I have applied it!
