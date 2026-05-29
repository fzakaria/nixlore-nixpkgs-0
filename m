From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] budslink: init at 0.1.5
Date: Fri, 29 May 2026 20:38:37 +0000
Message-ID: <523393.rc3326805373@nixpkgs.nixlore.dev>
In-Reply-To: <523393.patch.014b8de912cb@nixpkgs.nixlore.dev>
References: <523393@nixpkgs.nixlore.dev> <523393.patch.014b8de912cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523393#discussion_r3326805373
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/budslink/package.nix b/pkgs/by-name/bu/budslink/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  desktop-file-utils,
> +  appstream,
> +  appstream-glib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "budslink";
> +  version = "0.1.4";

version 0.1.5 has been released yesterday, you could update the init commit
