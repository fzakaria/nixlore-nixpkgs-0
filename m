From: "akotro" <akotro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-notification-http: init at 1.7.0
Date: Thu, 25 Sep 2025 10:44:50 +0000
Message-ID: <445639.rc2378638415@nixpkgs.nixlore.dev>
In-Reply-To: <445639.rc2378081078@nixpkgs.nixlore.dev>
References: <445639@nixpkgs.nixlore.dev> <445639.rc2378081078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445639#discussion_r2378638415
X-GitHub-Login: akotro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-notification-http/package.nix b/pkgs/by-name/cr/crowdsec-notification-http/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp notification-http $out/bin/
> +
> +    mkdir -p $out/share
> +    cp http.yaml $out/share/

Is this not pretty standard for publishing related config files? I'd be happy to change it to something else.
