From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-gnn: init at 1.0.3
Date: Fri, 21 Nov 2025 18:51:22 +0000
Message-ID: <439339.rc2550678058@nixpkgs.nixlore.dev>
In-Reply-To: <439339.rc2332593577@nixpkgs.nixlore.dev>
References: <439339@nixpkgs.nixlore.dev> <439339.rc2332593577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439339#discussion_r2550678058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow-gnn/default.nix b/pkgs/development/python-modules/tensorflow-gnn/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +        --set TF_USE_LEGACY_KERAS 1
> +    done
> +  '';
> +
> +  # Override the import check phase to set the environment variable
> +  pythonImportsCheckPhase = ''
> +    export TF_USE_LEGACY_KERAS=1
> +    runHook preInstallCheck

@siraben I think this is ~the last~ a comment that still needs attention.
