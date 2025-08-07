From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegis-rs: init at 0.4.0
Date: Thu, 07 Aug 2025 13:43:27 +0000
Message-ID: <431714.rc2260383966@nixpkgs.nixlore.dev>
In-Reply-To: <431714.patch.7ba7edad0309@nixpkgs.nixlore.dev>
References: <431714@nixpkgs.nixlore.dev> <431714.patch.7ba7edad0309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431714#discussion_r2260383966
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegis-rs/package.nix b/pkgs/by-name/ae/aegis-rs/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "aegis-rs";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Granddave";
> +    repo = "aegis-rs";
> +    rev = "v${version}";

nit:
```suggestion
    tag = "v${finalAttrs.version}";
```
