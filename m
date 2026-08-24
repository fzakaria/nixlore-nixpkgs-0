From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grayjay: 17 -> 18
Date: Mon, 24 Aug 2026 16:27:25 +0000
Message-ID: <498220.rc3845421798@nixpkgs.nixlore.dev>
In-Reply-To: <498220.patch.7dcbd2e62138@nixpkgs.nixlore.dev>
References: <498220@nixpkgs.nixlore.dev> <498220.patch.7dcbd2e62138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498220#discussion_r3845421798
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
> @@ -44,18 +45,23 @@
> [...]
> +    hash = "sha256-dhXUjj9x8v1bfHLPxNtcysj/eKeT3kkSeVuX6PKoykE=";
>      fetchSubmodules = true;
>      fetchLFS = true;
>    };
> +  justcefNative = fetchurl {
> +    url = "https://static.grayjay.app/justcef/1/JustCefNative-linux-x64.zip";
> +    hash = "sha256-LXOp+QZZcWBd8eP+BpK++AMBo9303+aIDEEYNVWekhE=";
> +  };

This is still vendored, it's just vendored explicitly rather than implicitly.
