From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meandmyshadow: init at 0-unstable-2024-12-12
Date: Thu, 28 May 2026 17:32:33 +0000
Message-ID: <525227.rc3319611484@nixpkgs.nixlore.dev>
In-Reply-To: <525227.rc3318926877@nixpkgs.nixlore.dev>
References: <525227@nixpkgs.nixlore.dev> <525227.rc3318926877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525227#discussion_r3319611484
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meandmyshadow/package.nix b/pkgs/by-name/me/meandmyshadow/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  lua5_3,
> +  libx11,
> +  makeWrapper,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meandmyshadow";
> +  version = "0-unstable-2024-12-12";

Yes I though of using that but got saw that the tag is from 2018 and the latest commit is from 2024. I will update with the above version.
