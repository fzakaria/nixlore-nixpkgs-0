From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Thu, 18 Jun 2026 01:21:06 +0000
Message-ID: <532664.rc3432421751@nixpkgs.nixlore.dev>
In-Reply-To: <532664.rc3429299349@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.rc3429299349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3432421751
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tala/package.nix b/pkgs/by-name/ta/tala/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +      url = "https://github.com/terrastruct/TALA/releases/download/v${version}/tala-v${version}-macos-amd64.tar.gz";
> +      hash = "sha256-IUUxkZXl5rZjlF02SSjo4Jh/jZa6zpo0wCY5fdX4LMg=";
> +    };
> +    aarch64-darwin = fetchurl {
> +      url = "https://github.com/terrastruct/TALA/releases/download/v${version}/tala-v${version}-macos-arm64.tar.gz";
> +      hash = "sha256-4dYb0jrSpwtG+tIypHFo/IK10hz+VydOAotgm5hdAiY=";
> +    };
> +  };

Good call
