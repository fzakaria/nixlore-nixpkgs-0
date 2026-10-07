From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vllm-tt-plugin: init at 0.1.0-unstable-2026-10-09
Date: Wed, 07 Oct 2026 14:47:57 +0000
Message-ID: <569767.rc4208367402@nixpkgs.nixlore.dev>
In-Reply-To: <569767.rc4207865818@nixpkgs.nixlore.dev>
References: <569767@nixpkgs.nixlore.dev> <569767.rc4207865818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569767#discussion_r4208367402
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm-tt-plugin/default.nix b/pkgs/development/python-modules/vllm-tt-plugin/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    owner = "tenstorrent";
> +    repo = "vllm-tt-plugin";
> +    rev = "3506696ccada3881862a5fc52cebe10ab5becf4c";
> +    hash = "sha256-ZJw8/PEsFYMsSBAihKjHhf0lb+XT8L/PCTkK7Pu46PI=";
> +  };
> +
> +  patches = lib.optionals (vllmVersion == "0.28") [ 
> +    ./vllm-0.28.patch

For cross-referencing:
- https://github.com/tenstorrent/vllm-tt-plugin/pull/101 (inspiration for `./vllm-0.28.patch`)
- https://github.com/tenstorrent/vllm-tt-plugin/pull/176 (very recent work in progress PR)
