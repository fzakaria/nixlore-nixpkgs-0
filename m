From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stl: init at 0.1.0-alpha.79
Date: Mon, 11 May 2026 05:44:38 +0000
Message-ID: <497241.rc3216574168@nixpkgs.nixlore.dev>
In-Reply-To: <497241.patch.7924146645e0@nixpkgs.nixlore.dev>
References: <497241@nixpkgs.nixlore.dev> <497241.patch.7924146645e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497241#discussion_r3216574168
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stl/package.nix b/pkgs/by-name/st/stl/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stainless-api";
> +    repo = "stainless-api-cli";
> +    rev = "v${version}";
> +    hash = "sha256-PrN4/mJmPgDeMXI5W/pM37uCJUurpkMvYGzSlabXKho=";
> +  };
> +
> +  nativeBuildInputs = [ go_1_25 ];

Does this have to be pinned or would a newer version work? If it has to be pinned, could you put a comment as to why?
