From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrig: init at 0.7.16
Date: Tue, 17 Nov 2026 16:54:10 +0000
Message-ID: <589554.rc4602889484@nixpkgs.nixlore.dev>
In-Reply-To: <589554.rc4602394131@nixpkgs.nixlore.dev>
References: <589554@nixpkgs.nixlore.dev> <589554.rc4602394131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589554#discussion_r4602889484
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrig/package.nix b/pkgs/by-name/op/openrig/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  versionCheckHook,
> +}:
> +
> +buildNpmPackage (finalAttrs: {
> +  pname = "openrig";
> +  version = "0.7.16";
> +
> +  nodejs = nodejs_22;

Done in efcf7ce; now using nodejs_24.
