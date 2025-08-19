From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 05:24:03 +0000
Message-ID: <434823.rc2284091626@nixpkgs.nixlore.dev>
In-Reply-To: <434823.r3130694208@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev> <434823.r3130694208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284091626
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "rtklib-explorer";
> +  version = "2.5.0";
> +  src = fetchFromGitHub {
> +    owner = "rtklibexplorer";
> +    repo = "RTKLIB";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
