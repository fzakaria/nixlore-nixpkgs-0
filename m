From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixseparatedebuginfod2: init package and module
Date: Sun, 27 Jul 2025 14:27:46 +0000
Message-ID: <428845.rc2234009686@nixpkgs.nixlore.dev>
In-Reply-To: <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
References: <428845@nixpkgs.nixlore.dev> <428845.patch.22bb61d1f848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428845#discussion_r2234009686
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix b/pkgs/by-name/ni/nixseparatedebuginfod2/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nixseparatedebuginfod2";
> +  version = "0.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "symphorien";
> +    repo = "nixseparatedebuginfod2";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
