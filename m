From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] disktui: init at 1.2.0
Date: Fri, 05 Dec 2025 01:56:31 +0000
Message-ID: <467941.rc2591157471@nixpkgs.nixlore.dev>
In-Reply-To: <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
References: <467941@nixpkgs.nixlore.dev> <467941.patch.49ffc74465e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467941#discussion_r2591157471
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/disktui/package.nix b/pkgs/by-name/di/disktui/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "disktui";
> +  version = "1.2.0";
> +  src = fetchFromGitHub {
> +    owner = "Maciejonos";
> +    repo = "disktui";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
