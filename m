From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tuliprox: init at 3.1.7
Date: Sat, 25 Oct 2025 08:52:46 +0000
Message-ID: <453861.rc2462672951@nixpkgs.nixlore.dev>
In-Reply-To: <453861.patch.effa71d5385e@nixpkgs.nixlore.dev>
References: <453861@nixpkgs.nixlore.dev> <453861.patch.effa71d5385e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453861#discussion_r2462672951
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuliprox/package.nix b/pkgs/by-name/tu/tuliprox/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "tuliprox";
> +  version = "3.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "euzu";
> +    repo = "tuliprox";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
