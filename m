From: "lenianiva" <lenianiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concourse: init at 7.14.2
Date: Sun, 28 Sep 2025 06:23:24 +0000
Message-ID: <440052.rc2384622364@nixpkgs.nixlore.dev>
In-Reply-To: <440052.rc2347539482@nixpkgs.nixlore.dev>
References: <440052@nixpkgs.nixlore.dev> <440052.rc2347539482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440052#discussion_r2384622364
X-GitHub-Login: lenianiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concourse/executable.nix b/pkgs/by-name/co/concourse/executable.nix
> @@ -0,0 +1,96 @@
> [...]
> +        cp ${elmWrapperScript} node_modules/elm/bin/elm
> +      '';
> +
> +    buildPhase = ''
> +      runHook preBuild
> +      yarn run build
> +      runHook postBuild
> +    '';

I don't think these are the same thing. The build failed after I switched to it.
