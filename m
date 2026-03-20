From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.gtk3: fix build add missing dependencies
Date: Fri, 20 Mar 2026 23:43:45 +0000
Message-ID: <501253.rc2968412328@nixpkgs.nixlore.dev>
In-Reply-To: <501253.rc2968377381@nixpkgs.nixlore.dev>
References: <501253@nixpkgs.nixlore.dev> <501253.rc2968377381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501253#discussion_r2968412328
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -495,6 +501,7 @@ in
>        util-linux
>        libselinux
>        libsepol
> +      systemd

moved  to buildInputs, pkg-config was looking for `libsystemd.pc`
