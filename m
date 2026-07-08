From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] previous: init at 3.9
Date: Wed, 08 Jul 2026 21:35:35 +0000
Message-ID: <439581.rc3547395125@nixpkgs.nixlore.dev>
In-Reply-To: <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
References: <439581@nixpkgs.nixlore.dev> <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439581#discussion_r3547395125
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/previous/package.nix b/pkgs/by-name/pr/previous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +
> +let
> +  revision = "1667";
> +in
> +stdenv.mkDerivation {
> +  pname = "previous";
> +  version = "3.9-unstable-2025-07-21";

4.4 was released with support for SDL3
