From: "amdlift" <amdlift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lichii: init at 457
Date: Sun, 06 Dec 2026 03:16:02 +0000
Message-ID: <596440.rc4814846931@nixpkgs.nixlore.dev>
In-Reply-To: <596440.rc4810083576@nixpkgs.nixlore.dev>
References: <596440@nixpkgs.nixlore.dev> <596440.rc4810083576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596440#discussion_r4814846931
X-GitHub-Login: amdlift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lichii/package.nix b/pkgs/by-name/li/lichii/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    NIX_CFLAGS_COMPILE = "-Wno-error=shadow -Wno-error=maybe-uninitialized";
> +  };
> +
> +  runtimeDependencies = [ (lib.getLib gamemode) ];
> +
> +  postInstall = ''
> +    install -Dm644 $src/dist/io.github.zortos293.lichii.desktop \
> +    -t $out/share/applications

Thank you for the feedback! I was thinking the same. I will make an issue over there.
