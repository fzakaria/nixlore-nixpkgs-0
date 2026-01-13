From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencore: init at 1.0.6
Date: Tue, 13 Jan 2026 08:25:06 +0000
Message-ID: <479419.rc2685367421@nixpkgs.nixlore.dev>
In-Reply-To: <479419.patch.f1f5d86123ee@nixpkgs.nixlore.dev>
References: <479419@nixpkgs.nixlore.dev> <479419.patch.f1f5d86123ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479419#discussion_r2685367421
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencore/package.nix b/pkgs/by-name/op/opencore/package.nix
> @@ -0,0 +1,151 @@
> [...]
> +    leaveDotGit = true;
> +    hash = "sha256-piwazCn0y+HWT9L+k9Ghk7sPZzVUYCXAtNEYXh1fG8g=";
> +  };
> +
> +  efibuild = fetchurl {
> +    url = "https://raw.githubusercontent.com/acidanthera/ocbuild/7138bdcd2d986972e509592ded562bb70f3fac28/efibuild.sh";
> +    hash = "sha256-uzIDgaiWEDcv8OPaDE7sP4olQ48wO9mRvt5qmItNCiY=";
> +  };

This is constructive critism, it would probably best to move these as separate packages and build them from source.
