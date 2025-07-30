From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{colombe,letters}: init at 0.12.0 resp. 0.4.0
Date: Wed, 30 Jul 2025 17:51:05 +0000
Message-ID: <429562.rc2243463272@nixpkgs.nixlore.dev>
In-Reply-To: <429562.patch.62d2f055adb1@nixpkgs.nixlore.dev>
References: <429562@nixpkgs.nixlore.dev> <429562.patch.62d2f055adb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429562#discussion_r2243463272
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/letters/default.nix b/pkgs/development/ocaml-modules/letters/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +in
> +buildDunePackage {
> +  inherit pname version;
> +  minimalOCamlVersion = "4.03";
> +  src = fetchFromGitHub {
> +    owner = "oxidizing";
> +    repo = pname;
> +    rev = version;

```suggestion
    repo = "letters";
    tag = version;
```
