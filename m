From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Sun, 27 Sep 2026 15:12:26 +0000
Message-ID: <565611.rc4115847326@nixpkgs.nixlore.dev>
In-Reply-To: <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
References: <565611@nixpkgs.nixlore.dev> <565611.patch.8c35a71e0de1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611#discussion_r4115847326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uvtools/package.nix b/pkgs/by-name/uv/uvtools/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +    license = lib.licenses.agpl3Plus;
> +    mainProgram = "UVtools";
> +    maintainers = with lib.maintainers; [ kanagawamarcos ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +    # build/platforms/*/libcvextern.so is a prebuilt native OpenCV wrapper

Can't we build that from source?
