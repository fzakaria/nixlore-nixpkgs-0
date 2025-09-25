From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Some CMake v4 fixes
Date: Thu, 25 Sep 2025 16:04:48 +0000
Message-ID: <444660.rc2379653715@nixpkgs.nixlore.dev>
In-Reply-To: <444660.patch.25414e6a317c@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev> <444660.patch.25414e6a317c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660#discussion_r2379653715
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qdldl/default.nix b/pkgs/development/python-modules/qdldl/default.nix
> @@ -1,25 +1,36 @@
> [...]
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-CxOZ4cSbW+1arI/WPvCKtwjTQMN/tCb+ABKLwfNrKG4=";
> +  src = fetchFromGitHub {
> +    owner = "osqp";
> +    repo = "qdldl-python";

I see this is a distinct github repo. Can we also adjust the meta fields (homepage/changelog) to point to the correct repo then?
