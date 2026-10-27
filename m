From: "thetayloredman" <thetayloredman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcrab: init at 0.4.1
Date: Tue, 27 Oct 2026 20:57:06 +0000
Message-ID: <579720.rc4394058328@nixpkgs.nixlore.dev>
In-Reply-To: <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
References: <579720@nixpkgs.nixlore.dev> <579720.patch.f4ba6839455b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579720#discussion_r4394058328
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lolcrab/package.nix b/pkgs/by-name/lo/lolcrab/package.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "mazznoer";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-AfdCK8Xi523o45Ft9aLZPt4dZDdNLsn04QFCUVdgS5A=";
> +  };
> +}

This package is missing a `meta` section, which would contain a description, license, maintainers, etc.
