From: "Lunkentuss" <Lunkentuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kftray: init at 0.27.30
Date: Fri, 17 Jul 2026 01:47:14 +0000
Message-ID: <450805.rc3599865261@nixpkgs.nixlore.dev>
In-Reply-To: <450805.rc3593978240@nixpkgs.nixlore.dev>
References: <450805@nixpkgs.nixlore.dev> <450805.rc3593978240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450805#discussion_r3599865261
X-GitHub-Login: Lunkentuss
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

Or it seems like some test cases fails. I'll see if I can fix it somehow.
