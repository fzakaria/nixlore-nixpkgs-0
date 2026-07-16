From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Thu, 16 Jul 2026 08:52:42 +0000
Message-ID: <450805.rc3593978240@nixpkgs.nixlore.dev>
In-Reply-To: <450805.patch.2fd23d1cacb7@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev> <450805.patch.2fd23d1cacb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#discussion_r3593978240
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kf/kftray/package.nix b/pkgs/by-name/kf/kftray/package.nix
> @@ -0,0 +1,145 @@
> [...]
> +        "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> +    '';
> +
> +    postInstall = ''
> +      ln -s ${kftrayBinaries}/bin/kftui $out/bin
> +    '';
> +
> +    doCheck = false;

Please put a comment why the tests are disabled. (Require running Kubernetes?)
