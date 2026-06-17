From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netlist2svg: init at 1.1.5
Date: Wed, 17 Jun 2026 19:51:44 +0000
Message-ID: <532190.rc3431032006@nixpkgs.nixlore.dev>
In-Reply-To: <532190.patch.c87c50b426ee@nixpkgs.nixlore.dev>
References: <532190@nixpkgs.nixlore.dev> <532190.patch.c87c50b426ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532190#discussion_r3431032006
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netlist2svg/package.nix b/pkgs/by-name/ne/netlist2svg/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "netlist2svg";
> +  version = "1.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "ajsb85";
> +    repo = "netlist2svg";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
