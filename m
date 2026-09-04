From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-sitemap: init at 0.1.2
Date: Fri, 04 Sep 2026 14:36:21 +0000
Message-ID: <556802.rc3935050423@nixpkgs.nixlore.dev>
In-Reply-To: <556802.rc3879324751@nixpkgs.nixlore.dev>
References: <556802@nixpkgs.nixlore.dev> <556802.rc3879324751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556802#discussion_r3935050423
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-sitemap/package.nix b/pkgs/by-name/md/mdbook-sitemap/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-7Rlrrnya8axhM4r9NxyONXkVL2lQde1BCfR3o+SIz/k=";
> +
> +  nativeCheckInputs = [ mdbook ];
> +  preCheck = ''
> +    PATH+=":$(echo "$PWD"/target/*/release)"
> +  '';

Do you approuve this comment ? Do you prefer your comment ?
