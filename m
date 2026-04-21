From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holesail: init at 1.10.1
Date: Tue, 21 Apr 2026 13:48:09 +0000
Message-ID: <432474.rc3117886154@nixpkgs.nixlore.dev>
In-Reply-To: <432474.patch.4558d071c021@nixpkgs.nixlore.dev>
References: <432474@nixpkgs.nixlore.dev> <432474.patch.4558d071c021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432474#discussion_r3117886154
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/holesail/package.nix b/pkgs/by-name/ho/holesail/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cp ${./package-lock.json} package-lock.json
> +  '';
> +
> +  npmDepsHash = "sha256-WRgC0IH/1Tuw69HQ7Nyf07lAI6SjOpYkIkux9vj8gLw=";
> +
> +  npmPackFlags = [ "--ignore-scripts" ];
> +
> +  dontNpmBuild = true;

Just noting that it seems like there could be a possibility of building to a native binary with the upstream scripts now. But that doesn't have to be done right now, maybe I'll take a crack at it in a follow-up.
