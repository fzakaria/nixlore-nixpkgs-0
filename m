From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymediainfo: fix build, modernize
Date: Sat, 14 Nov 2026 09:54:35 +0000
Message-ID: <588048.rc4572892842@nixpkgs.nixlore.dev>
In-Reply-To: <588048.patch.b54c46fc4be8@nixpkgs.nixlore.dev>
References: <588048@nixpkgs.nixlore.dev> <588048.patch.b54c46fc4be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588048#discussion_r4572892842
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
> @@ -1,50 +1,56 @@
> [...]
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-DV31nsxhXiTFbzA7j2UVecasyrcmVxXl1CkYbXuiFRQ=";
> +  src = fetchFromGitHub {
> +    owner = "sbraz";
> +    repo = "pymediainfo";
> +    tag = "v${finalAttrs.version}";
> +    sha256 = "sha256-DWw/UUXP8DsaulNX1SrKUEptMR52q1QJRf5xlSP2heg=";

`hash` is preferred for SRI hashes
