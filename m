From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] getdp: 3.6.0 -> 3.6.0-unstable-2025-10-25, gmsh: 4.14.0 -> 4.15.0, adopt
Date: Wed, 05 Nov 2025 09:52:33 +0000
Message-ID: <458308.rc2493755637@nixpkgs.nixlore.dev>
In-Reply-To: <458308.rc2493688971@nixpkgs.nixlore.dev>
References: <458308@nixpkgs.nixlore.dev> <458308.rc2493688971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458308#discussion_r2493755637
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/getdp/package.nix b/pkgs/by-name/ge/getdp/package.nix
> @@ -14,12 +14,16 @@
> [...]
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.onelab.info";
> +    owner = "getdp";
> +    repo = "getdp";
> +    rev = "cac7f393ac34be1618b588083d2e391efd4976f7";
> +    hash = "sha256-yiqi9Fb3UM81iJtpU+Mg71BB73injdkWCzbJGgor4ww=";
>    };

AFAIK it was never listed as official release. It was a development release, and it was the bot that updated to it https://github.com/NixOS/nixpkgs/pull/293632

https://repology.org/project/getdp/versions

Only nixpkgs have 3.6.0
correction: fedora too, so it might be fine
