From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot3: 3.6 -> 3.6.2
Date: Tue, 20 Jan 2026 18:26:42 +0000
Message-ID: <480915.rc2709583324@nixpkgs.nixlore.dev>
In-Reply-To: <480915.rc2701973308@nixpkgs.nixlore.dev>
References: <480915@nixpkgs.nixlore.dev> <480915.rc2701973308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480915#discussion_r2709583324
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/3/mono/update-glue-version.sh b/pkgs/development/tools/godot/3/mono/update-glue-version.sh
> @@ -27,7 +27,7 @@ steam-run "$gddir"/Godot_v$gdversion-stable_mono_x11_64/Godot_v$gdversion-stable
>  # Extract the glue version.
>  glueversion=$(grep -Po '(?<=get_cs_glue_version\(\) \{ return )[0-9]+(?=; \})' "$gluedir"/mono_glue.gen.cpp)
> 
> -patchdir=./patches/gen_cs_glue_version.py/
> +patchdir="$(dirname -- "$0")/patches/gen_cs_glue_version.py/"

To be clear, I'm happy to merge this if this one change is removed.  We can use another PR to discuss update script changes.
