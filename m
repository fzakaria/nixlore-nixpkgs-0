From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixfmt-rs: init at 0.1.4
Date: Sun, 03 May 2026 08:41:36 +0000
Message-ID: <515926.rc3177860140@nixpkgs.nixlore.dev>
In-Reply-To: <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
References: <515926@nixpkgs.nixlore.dev> <515926.patch.baf250e5c616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515926#discussion_r3177860140
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-rs/package.nix b/pkgs/by-name/ni/nixfmt-rs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "nixfmt-rs";
> +  version = "0.2.0";
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

We also now have a manpage:

https://github.com/Mic92/nixfmt-rs/pull/56
