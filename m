From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nail-parquet: init at 1.6.5
Date: Mon, 06 Oct 2025 13:18:34 +0000
Message-ID: <449066.rc2406250529@nixpkgs.nixlore.dev>
In-Reply-To: <449066.patch.daf134463735@nixpkgs.nixlore.dev>
References: <449066@nixpkgs.nixlore.dev> <449066.patch.daf134463735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449066#discussion_r2406250529
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nail-parquet/package.nix b/pkgs/by-name/na/nail-parquet/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nail-parquet";
> +  version = "1.6.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Vitruves";
> +    repo = "nail-parquet";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
