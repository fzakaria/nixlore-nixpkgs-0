From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbmail: init at 3.5.5
Date: Thu, 12 Feb 2026 04:31:50 +0000
Message-ID: <489477.rc2796721431@nixpkgs.nixlore.dev>
In-Reply-To: <489477.patch.3bb95d4b0f43@nixpkgs.nixlore.dev>
References: <489477@nixpkgs.nixlore.dev> <489477.patch.3bb95d4b0f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489477#discussion_r2796721431
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbmail/package.nix b/pkgs/by-name/db/dbmail/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    libmhash
> +    libevent
> +    libxcrypt
> +    libzdb
> +    openssl
> +  ];
> +
> +  strictDeps = true;

__structuredAttrs = true is also nice
