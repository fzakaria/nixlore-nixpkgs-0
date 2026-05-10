From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopuz: init at 0.6.0
Date: Sun, 10 May 2026 21:49:55 +0000
Message-ID: <518849.rc3215579483@nixpkgs.nixlore.dev>
In-Reply-To: <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
References: <518849@nixpkgs.nixlore.dev> <518849.patch.aa7cae855436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518849#discussion_r3215579483
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +      if stdenv.isLinux then
> +        ''
> +          cp -r target/dx/kopuz/release/linux/app/* $out/bin/
> +
> +          install -Dm644 data/com.temidaradev.kopuz.desktop \
> +            $out/share/applications/com.temidaradev.kopuz.desktop
> +          substituteInPlace $out/share/applications/com.temidaradev.kopuz.desktop \
> +            --replace-fail "Exec=kopuz" "Exec=$out/bin/kopuz"

```suggestion

```
