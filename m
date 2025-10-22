From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] level-zero: Fix NixOS GPU driver lookup
Date: Wed, 22 Oct 2025 21:20:20 +0000
Message-ID: <432446.rc2453381445@nixpkgs.nixlore.dev>
In-Reply-To: <432446.rc2414229571@nixpkgs.nixlore.dev>
References: <432446@nixpkgs.nixlore.dev> <432446.rc2414229571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432446#discussion_r2453381445
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/level-zero/setup-hook.sh b/pkgs/by-name/le/level-zero/setup-hook.sh
> @@ -0,0 +1,7 @@
> +if [ -d /run/opengl-driver/lib ]; then
> +  export LD_LIBRARY_PATH="/run/opengl-driver/lib:$LD_LIBRARY_PATH"
> +fi
> +
> +if [ -d /run/opengl-driver-32/lib ]; then
> +  export LD_LIBRARY_PATH="/run/opengl-driver-32/lib:$LD_LIBRARY_PATH"

Done. Please have a look once again @SuperSandro2000 ;)
