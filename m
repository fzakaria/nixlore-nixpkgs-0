From: "pokon548" <pokon548@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] animeko: reinit at 5.2.0
Date: Mon, 17 Nov 2025 13:34:38 +0000
Message-ID: <462560.rc2534099177@nixpkgs.nixlore.dev>
In-Reply-To: <462560.rc2534048383@nixpkgs.nixlore.dev>
References: <462560@nixpkgs.nixlore.dev> <462560.rc2534048383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462560#discussion_r2534099177
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
> @@ -0,0 +1,293 @@
> [...]
> +      #emaryn     # Seems he / she is no longer in maintainer list. Keeping this as a commment to give a credit :)
> +      pokon548
> +    ];
> +    sourceProvenance = with lib.sourceTypes; [
> +      fromSource
> +      binaryBytecode
> +    ];
> +    platforms = [ "x86_64-linux" ];

Linux aarch64 is not (officially) supported by upstream, and I currently do not have any machine to properly test if it actually works on aarch64 machine. I would like to leave it as-is for now unless someone report it actually works.
