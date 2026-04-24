From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] veila: init at 0.4.0
Date: Fri, 24 Apr 2026 17:49:08 +0000
Message-ID: <511803.rc3139420552@nixpkgs.nixlore.dev>
In-Reply-To: <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
References: <511803@nixpkgs.nixlore.dev> <511803.patch.a4290796278c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511803#discussion_r3139420552
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veila/package.nix b/pkgs/by-name/ve/veila/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +    install -Dm755 "$curtain_bin" "$out/bin/veila-curtain"
> +
> +    mkdir -p "$out/share/veila"
> +    cp -R assets/bg "$out/share/veila/"
> +    cp -R assets/fonts "$out/share/veila/"
> +    cp -R assets/icons "$out/share/veila/"
> +    cp -R assets/systemd "$out/share/veila/"
> +    cp -R assets/themes "$out/share/veila/"

nitpick: I think we prefer to use `install` instead of `cp`
