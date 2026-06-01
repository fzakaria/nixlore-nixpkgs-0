From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parados: init at 2.26
Date: Mon, 01 Jun 2026 15:34:02 +0000
Message-ID: <526588.rc3335329440@nixpkgs.nixlore.dev>
In-Reply-To: <526588.rc3333252504@nixpkgs.nixlore.dev>
References: <526588@nixpkgs.nixlore.dev> <526588.rc3333252504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526588#discussion_r3335329440
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parados/package.nix b/pkgs/by-name/pa/parados/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  strictDeps = true;
> +
> +  makeFlags = [
> +    "PREFIX=$(out)"
> +  ];
> +

so as far as i understand, because the version in the tag is and the program version are unrelated nix-update-script can't infer a the correct version, it just extracts from the tag. i don't think i should add it then, right?
