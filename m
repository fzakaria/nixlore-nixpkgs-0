From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cruise: init at 1.1.0
Date: Wed, 08 Oct 2025 00:11:30 +0000
Message-ID: <449342.rc2412216257@nixpkgs.nixlore.dev>
In-Reply-To: <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
References: <449342@nixpkgs.nixlore.dev> <449342.patch.5aabe8117721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449342#discussion_r2412216257
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cruise/package.nix b/pkgs/by-name/cr/cruise/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "cruise";
> +  version = "1.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "NucleoFusion";
> +    repo = "cruise";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
