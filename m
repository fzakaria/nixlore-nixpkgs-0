From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tixati: init at 3.42
Date: Tue, 27 Jan 2026 06:48:31 +0000
Message-ID: <483026.rc2730509191@nixpkgs.nixlore.dev>
In-Reply-To: <483026.patch.b40906ccaa6b@nixpkgs.nixlore.dev>
References: <483026@nixpkgs.nixlore.dev> <483026.patch.b40906ccaa6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483026#discussion_r2730509191
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    substituteInPlace $out/share/applications/tixati.desktop \
> +      --replace-fail "Exec=tixati" "Exec=$out/bin/tixati"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Simple and Easy to Use Bittorrent Client";

a changelog entry can be added `https://tixati.com/news`
