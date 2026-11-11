From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flectar-mail: init at 0.1.0-alpha.7
Date: Wed, 11 Nov 2026 04:34:43 +0000
Message-ID: <583789.rc4534037939@nixpkgs.nixlore.dev>
In-Reply-To: <583789.patch.f45996359ceb@nixpkgs.nixlore.dev>
References: <583789@nixpkgs.nixlore.dev> <583789.patch.f45996359ceb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583789#discussion_r4534037939
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flectar-mail/package.nix b/pkgs/by-name/fl/flectar-mail/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  buildInputs = [
> +    dbus
> +    fontconfig
> +    sqlite
> +  ];
> +
> +  env.LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";

Can be removed. This is now default since #537108 was merged [1]

[1] https://github.com/NixOS/nixpkgs/pull/537108/changes#diff-2dad79533e4c2ea67623e4c28dd4edf1ae143fcaed75f41cc4bb714f40eba18fR112
