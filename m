From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.mkCoqDerivation: add support for release.<version>.hash
Date: Tue, 02 Sep 2025 09:09:49 +0000
Message-ID: <436779.rc2315435291@nixpkgs.nixlore.dev>
In-Reply-To: <436779.patch.fb8711debc11@nixpkgs.nixlore.dev>
References: <436779@nixpkgs.nixlore.dev> <436779.patch.fb8711debc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436779#discussion_r2315435291
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/metalib/default.nix b/pkgs/development/coq-modules/metalib/default.nix
> @@ -22,8 +22,8 @@
>        }
>      ] null;
>    releaseRev = v: "coq${v}";
> -  release."8.15".sha256 = "0wbp058zwa4bkdjj38aysy2g1avf9nrh8q23a3dil0q00qczi616";
> -  release."8.10".sha256 = "0wbypc05d2lqfm9qaw98ynr5yc1p0ipsvyc3bh1rk9nz7zwirmjs";
> +  release."8.15".hash = "sha256-Jpj4GQYAAxrbUENgBLNNbqvwhNdeoSFlm4so/lEBd3E=";
> +  release."8.10".hash = "sha256-WtYc+T/fppkDXIP5rW8ENzBfsvUocYVTdZiKVgC7fnE=";

Can’t you just prepend `sha256:` here? Changing the hash format makes reviewing a pain…
