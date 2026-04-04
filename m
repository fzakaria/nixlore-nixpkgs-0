From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sat, 04 Apr 2026 19:40:38 +0000
Message-ID: <506231.rc3035965967@nixpkgs.nixlore.dev>
In-Reply-To: <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.patch.431c40bb4bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3035965967
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-mixer/package.nix b/pkgs/by-name/sd/sdl3-mixer/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sdl3-mixer";
> +  version = "3.2.0";
> +
> +  outputs = [
> +    "lib"
> +    "dev"
> +    "out"

this output only contains `share/licenses/SDL3_mixer/LICENSE.txt`, maybe remove `lib`?
