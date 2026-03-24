From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rime-tlpa: init at 0.2
Date: Tue, 24 Mar 2026 01:43:41 +0000
Message-ID: <501822.rc2978525878@nixpkgs.nixlore.dev>
In-Reply-To: <501822.patch.1d8e3f3d81e2@nixpkgs.nixlore.dev>
References: <501822@nixpkgs.nixlore.dev> <501822.patch.1d8e3f3d81e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501822#discussion_r2978525878
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-tlpa/package.nix b/pkgs/by-name/ri/rime-tlpa/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  pname = "rime-tlpa";
> +  version = "0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "AlanJui";
> +    repo = "rime-tlpa";
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "sha256-kKGdnmCONEtPt5vnA/8dc2y/wyZE7sgI3j4YVuBIFYQ=";

This is no longer current practice.


```suggestion
    hash = "sha256-kKGdnmCONEtPt5vnA/8dc2y/wyZE7sgI3j4YVuBIFYQ=";
```
