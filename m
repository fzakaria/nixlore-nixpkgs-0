From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libremdb: init at 4.5.0
Date: Fri, 16 Oct 2026 17:25:54 +0000
Message-ID: <519187.rc4297386052@nixpkgs.nixlore.dev>
In-Reply-To: <519187.patch.d797d0fb3971@nixpkgs.nixlore.dev>
References: <519187@nixpkgs.nixlore.dev> <519187.patch.d797d0fb3971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519187#discussion_r4297386052
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libremdb/package.nix b/pkgs/by-name/li/libremdb/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    mainProgram = "libremdb";
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "armv7l-linux"
> +      "s390x-linux"
> +      "x86_64-linux"
> +    ];

Was it failing on a specific platform ?
