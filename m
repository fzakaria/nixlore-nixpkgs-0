From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add TuringDB package
Date: Sat, 31 Jan 2026 22:27:32 +0000
Message-ID: <485413.rc2750123070@nixpkgs.nixlore.dev>
In-Reply-To: <485413.r3733779259@nixpkgs.nixlore.dev>
References: <485413@nixpkgs.nixlore.dev> <485413.r3733779259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485413#discussion_r2750123070
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turingdb/default.nix b/pkgs/by-name/tu/turingdb/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +  preConfigure = ''
> +    if [ ! -d "common/.git" ]; then
> +      echo "Warning: Submodules might not be properly initialized"
> +    fi
> +  '';
> +
> +  doCheck = false;

Why are check disabled? Can you add a comment explaining the issues?
