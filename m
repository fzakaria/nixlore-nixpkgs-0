From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seniorpw: init at 0.8.1
Date: Tue, 16 Sep 2025 07:38:18 +0000
Message-ID: <442983.rc2351254897@nixpkgs.nixlore.dev>
In-Reply-To: <442983.rc2349229210@nixpkgs.nixlore.dev>
References: <442983@nixpkgs.nixlore.dev> <442983.rc2349229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442983#discussion_r2351254897
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seniorpw/package.nix b/pkgs/by-name/se/seniorpw/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    [source.vendored-sources]
> +    directory = "${cargoDeps}"
> +    EOF
> +        export CARGO_NET_OFFLINE=true
> +        make
> +  '';
> +
> +  installPhase = ''

Why? The current way of writing is incorrect
