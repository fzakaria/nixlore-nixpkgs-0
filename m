From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosh: init at 0.4.0
Date: Mon, 05 Oct 2026 18:37:56 +0000
Message-ID: <568314.rc4187463924@nixpkgs.nixlore.dev>
In-Reply-To: <568314.patch.5b6f34782042@nixpkgs.nixlore.dev>
References: <568314@nixpkgs.nixlore.dev> <568314.patch.5b6f34782042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568314#discussion_r4187463924
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +  postInstall = ''
> +    make install prefix="$out"
> +    mkdir -p "$doc/share/cosh"
> +    cp -Tr doc/ "$doc/share/cosh"
> +  '';
> +
> +  meta = {
> +    description = "concatenative command-line shell";

Looking through existing `description`s, they seem to start with a capital letter.

Edit: Yep, it's even [documented](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes):

> meta.description must: [...] Be capitalized.
