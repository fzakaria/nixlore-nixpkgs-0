From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beansprout: init at 1.1.1
Date: Mon, 26 Oct 2026 20:59:33 +0000
Message-ID: <574533.rc4382408747@nixpkgs.nixlore.dev>
In-Reply-To: <574533.rc4369459097@nixpkgs.nixlore.dev>
References: <574533@nixpkgs.nixlore.dev> <574533.rc4369459097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574533#discussion_r4382408747
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beansprout/package.nix b/pkgs/by-name/be/beansprout/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  zig,
> +
> +  withManpages ? true,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "beansprout";
> +  version = "1.2.0-unstable-2026-10-21";

My main complaint though was that we shouldn’t be making up version like 1.2 that don’t exist yet
