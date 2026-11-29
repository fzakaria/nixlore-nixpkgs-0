From: "lethargii" <lethargii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomm: init at 0.15.2
Date: Sun, 29 Nov 2026 09:35:37 +0000
Message-ID: <581037.rc4730845990@nixpkgs.nixlore.dev>
In-Reply-To: <581037.rc4724403654@nixpkgs.nixlore.dev>
References: <581037@nixpkgs.nixlore.dev> <581037.rc4724403654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581037#discussion_r4730845990
X-GitHub-Login: lethargii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomm/package.nix b/pkgs/by-name/no/nomm/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +  '';
> +
> +  postInstall = ''
> +    install -Dm644 src/nomm/shenanigans.yaml $out/bin/shenanigans.yaml
> +    install -Dm644 release_bites.yaml $out/bin/release_bites.yaml

I updated using @RoGreat solution.
