From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 07:53:19 +0000
Message-ID: <546633.rc3702183315@nixpkgs.nixlore.dev>
In-Reply-To: <546633.patch.315c64a994f0@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.patch.315c64a994f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702183315
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    "nvmath"
> +  ];
> +
> +  meta = {
> +    description = "NVIDIA Math Libraries for the Python Ecosystem";
> +    homepage = "https://pypi.org/project/nvmath-python";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ eljamm ];

Could we add the ngi team? as it is foss and we are allowed to maintain core dependencies like this.
