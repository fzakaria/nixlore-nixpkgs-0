From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimblue: init at 0-unstable-2026-05-04
Date: Sat, 16 May 2026 00:43:07 +0000
Message-ID: <511882.rc3251676840@nixpkgs.nixlore.dev>
In-Reply-To: <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
References: <511882@nixpkgs.nixlore.dev> <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882#discussion_r3251676840
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    hash = "sha256-M7/mfsaRNTzEWpNFsJuBVSwnWlcBjwXxB2nrZbv7uRI=";
> +  };
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +
> +  installPhase = ''

You need to runHook {pre,post}Install
