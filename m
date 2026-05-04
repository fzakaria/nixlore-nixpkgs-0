From: "jjacke13" <jjacke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] holesail: init at 1.10.1
Date: Mon, 04 May 2026 16:38:56 +0000
Message-ID: <432474.rc3182998339@nixpkgs.nixlore.dev>
In-Reply-To: <432474.rc3117886154@nixpkgs.nixlore.dev>
References: <432474@nixpkgs.nixlore.dev> <432474.rc3117886154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432474#discussion_r3182998339
X-GitHub-Login: jjacke13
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

i 've been working on a C++ implementation of the underlying protocol (HyperDHT). It is working pretty well and in the short future we can have holesail written in any language we like ;) so single binary will be trivial ;)
