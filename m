From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncbi-amrfinderplus: init at 4.0.23
Date: Tue, 09 Sep 2025 03:16:37 +0000
Message-ID: <440970.rc2331899268@nixpkgs.nixlore.dev>
In-Reply-To: <440970.patch.5c157ef08270@nixpkgs.nixlore.dev>
References: <440970@nixpkgs.nixlore.dev> <440970.patch.5c157ef08270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440970#discussion_r2331899268
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix b/pkgs/by-name/nc/ncbi-amrfinderplus/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "ncbi-amrfinderplus";
> +  version = "4.0.23";
> +
> +  src = fetchFromGitHub {
> +    owner = "ncbi";
> +    repo = "amr";
> +    rev = "amrfinder_v${version}";

```suggestion
    tag = "amrfinder_v${version}";
```
