From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtsfmt: init at 0.5.0
Date: Wed, 15 Oct 2025 20:33:42 +0000
Message-ID: <452221.rc2433867370@nixpkgs.nixlore.dev>
In-Reply-To: <452221.patch.8011ba8356d1@nixpkgs.nixlore.dev>
References: <452221@nixpkgs.nixlore.dev> <452221.patch.8011ba8356d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452221#discussion_r2433867370
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dtsfmt/package.nix b/pkgs/by-name/dt/dtsfmt/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "dtsfmt";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mskelton";
> +    repo = "dtsfmt";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
