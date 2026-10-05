From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oclgrind: init at 26.03.1
Date: Mon, 05 Oct 2026 20:50:10 +0000
Message-ID: <502477.rc4188647936@nixpkgs.nixlore.dev>
In-Reply-To: <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
References: <502477@nixpkgs.nixlore.dev> <502477.patch.ee43d802e86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502477#discussion_r4188647936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/oclgrind/package.nix b/pkgs/by-name/oc/oclgrind/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "oclgrind";
> +  version = "26.03.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "jrprice";
> +    repo = "oclgrind";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
