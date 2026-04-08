From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Wed, 08 Apr 2026 11:40:15 +0000
Message-ID: <504118.rc3051063877@nixpkgs.nixlore.dev>
In-Reply-To: <504118.rc3037099832@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.rc3037099832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3051063877
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    packaging
> +    pandas
> +    pysam
> +    requests
> +    scipy
> +  ];
> +
> +  propagateBuildInputs = [ phylophlan ];

https://github.com/biobakery/biobakery/wiki/metaphlan4

They have a tutorial with some files to test the workflow. I can do whenever I have some free time.
