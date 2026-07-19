From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-diagrams: init at 0.9.0
Date: Sun, 19 Jul 2026 12:09:35 +0000
Message-ID: <495231.rc3610518487@nixpkgs.nixlore.dev>
In-Reply-To: <495231.rc2908212083@nixpkgs.nixlore.dev>
References: <495231@nixpkgs.nixlore.dev> <495231.rc2908212083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495231#discussion_r3610518487
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kube-diagrams/package.nix b/pkgs/by-name/ku/kube-diagrams/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp -r bin/* $out/bin/
> +    chmod +x $out/bin/*-diagrams

Than we need to patch that and change that path.
