From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metaphlan: init at 4.2.4
Date: Sun, 05 Apr 2026 18:20:24 +0000
Message-ID: <504118.rc3037185686@nixpkgs.nixlore.dev>
In-Reply-To: <504118.rc3037099530@nixpkgs.nixlore.dev>
References: <504118@nixpkgs.nixlore.dev> <504118.rc3037099530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504118#discussion_r3037185686
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/metaphlan/package.nix b/pkgs/by-name/me/metaphlan/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pandas
> +    pysam
> +    requests
> +    scipy
> +  ];
> +
> +  propagateBuildInputs = [ phylophlan ];
> +

If this is an importable thing, it's internal, undocumented, and unsupported.
