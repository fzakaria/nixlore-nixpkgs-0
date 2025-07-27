From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.beetcamp: init at 0.22.0
Date: Sun, 27 Jul 2025 08:18:27 +0000
Message-ID: <428185.rc2233860042@nixpkgs.nixlore.dev>
In-Reply-To: <428185.patch.290fffd83498@nixpkgs.nixlore.dev>
References: <428185@nixpkgs.nixlore.dev> <428185.patch.290fffd83498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428185#discussion_r2233860042
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  # Note: `pythonImportsCheck` is disabled as importing attempts to create the
> +  # config directory.
> +
> +  meta = {
> +    description = "Bandcamp autotagger source for beets (http://beets.io)";
> +    homepage = "https://pypi.org/project/beetcamp/";

also
