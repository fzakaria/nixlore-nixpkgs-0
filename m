From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] termpicker: init
Date: Sat, 12 Sep 2026 12:33:55 +0000
Message-ID: <556807.rc3996207635@nixpkgs.nixlore.dev>
In-Reply-To: <556807.patch.26e78577759b@nixpkgs.nixlore.dev>
References: <556807@nixpkgs.nixlore.dev> <556807.patch.26e78577759b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556807#discussion_r3996207635
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/termpicker/package.nix b/pkgs/by-name/te/termpicker/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-M5YZaJdv9D8NkwD+T8tAtGH5P4IKcgjqpUoKVfLo+C0=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''
> +    $out/bin/termpicker docs --format man > termpicker.1

`postInstall` fails on all platforms because there is no `--format` flag. Furthermore, I don't think `termpicker docs` exists either.
