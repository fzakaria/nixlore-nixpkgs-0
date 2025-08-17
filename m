From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neolight: init at 1.4.0
Date: Sun, 17 Aug 2025 02:21:14 +0000
Message-ID: <434361.rc2280690029@nixpkgs.nixlore.dev>
In-Reply-To: <434361.patch.a3eddc57a20e@nixpkgs.nixlore.dev>
References: <434361@nixpkgs.nixlore.dev> <434361.patch.a3eddc57a20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434361#discussion_r2280690029
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neolight/package.nix b/pkgs/by-name/ne/neolight/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  fetchFromGitHub,
> +}:
> +xkeyboard_config.overrideAttrs (old: {
> +  neolightSrc = fetchFromGitHub {
> +    owner = "mihi314";
> +    repo = "neolight";
> +    tag = "v1.4.0";
> +    sha256 = "sha256-m1beegjPPiyQpmiqp5NvCCjBvpebH79A0R7PNjc0Xd8=";

```suggestion
    hash = "sha256-m1beegjPPiyQpmiqp5NvCCjBvpebH79A0R7PNjc0Xd8=";
```
