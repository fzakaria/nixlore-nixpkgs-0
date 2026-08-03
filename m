From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.emerge: init at 2.8.1
Date: Mon, 03 Aug 2026 08:25:17 +0000
Message-ID: <546633.rc3702374831@nixpkgs.nixlore.dev>
In-Reply-To: <546633.rc3702183315@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev> <546633.rc3702183315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633#discussion_r3702374831
X-GitHub-Login: eljamm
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

I was hesitant to do so at first since it's not an NGI project, but your bring up a good point about it being a core dep. Added.
