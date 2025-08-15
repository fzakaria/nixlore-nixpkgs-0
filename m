From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 00:00:37 +0000
Message-ID: <433781.rc2277974162@nixpkgs.nixlore.dev>
In-Reply-To: <433781.rc2277940953@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev> <433781.rc2277940953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#discussion_r2277974162
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    groupId = "org.jspecify";
> +    artifactId = "jspecify";
> +    inherit version;
> +    hash = "sha256-H61ua+dVd4Hk0zcp1Jrhzcj92m/kd7sMxozjUer9+6s=";
> +  };
> +
> +  installPhase = ''
> +    install -m444 -D ${src}/share/java/*${pname}-${version}.jar "$out/share/java/${pname}-${version}.jar"

OK, this time I pushed it to the right place (and verified in the GitHub UI.)
