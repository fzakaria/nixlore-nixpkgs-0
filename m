From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Fri, 09 Oct 2026 11:28:12 +0000
Message-ID: <569767.rc4229604350@nixpkgs.nixlore.dev>
In-Reply-To: <569767.patch.94911f84bd65@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.patch.94911f84bd65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4229604350
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    repo = "vllm-tt-plugin";
> +    rev = "3506696ccada3881862a5fc52cebe10ab5becf4c";
> +    hash = "sha256-ZJw8/PEsFYMsSBAihKjHhf0lb+XT8L/PCTkK7Pu46PI=";
> +  };
> +
> +  patches = lib.optionals (vllmVersion == "0.28") [
> +    ./vllm-028.patch
> +  ];

Let's get the vllm 0.29.0 bump in first.
