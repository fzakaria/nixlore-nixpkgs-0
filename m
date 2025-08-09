From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomlc17: init at 250712
Date: Sat, 09 Aug 2025 08:04:30 +0000
Message-ID: <432041.rc2264591055@nixpkgs.nixlore.dev>
In-Reply-To: <432041.rc2264174813@nixpkgs.nixlore.dev>
References: <432041@nixpkgs.nixlore.dev> <432041.rc2264174813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432041#discussion_r2264591055
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlc17/package.nix b/pkgs/by-name/to/tomlc17/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  doCheck = false; # tries to download toml-test suite
> +
> +  installFlags = [
> +    "prefix=${placeholder "out"}"
> +  ];
> +

> Instead of providing separate reviews, press "Start conversation" instead of "Add single comment" and, after you made comments, submit them by pressing "Finish conversation"/"Submit review" (looks differently sometimes) in the upper right corner

Thanks!  Will do.
