From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{colombe,letters}: init at 0.12.0 resp. 0.4.0
Date: Mon, 04 Aug 2025 09:19:26 +0000
Message-ID: <429562.rc2250906242@nixpkgs.nixlore.dev>
In-Reply-To: <429562.patch.4028dc0055c5@nixpkgs.nixlore.dev>
References: <429562@nixpkgs.nixlore.dev> <429562.patch.4028dc0055c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429562#discussion_r2250906242
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/colombe/default.nix b/pkgs/development/ocaml-modules/colombe/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  minimalOCamlVersion = "4.03";
> +  src = fetchFromGitHub {
> +    owner = "mirage";
> +    repo = "colombe";
> +    tag = "v${version}";
> +    hash = "sha256-5uP1yTZgG8SbGIZID/xbuOs6I93toFeI6Fk1IZX4ptw=";
> +  };
> +  buildInputs = [

```suggestion
  propagatedBuildInputs = [
```
