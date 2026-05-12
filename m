From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Tue, 12 May 2026 13:32:07 +0000
Message-ID: <514876.rc3226782575@nixpkgs.nixlore.dev>
In-Reply-To: <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.patch.12538cf64146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3226782575
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macaulay2/package.nix b/pkgs/by-name/ma/macaulay2/package.nix
> @@ -0,0 +1,272 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "macaulay2";
> +  version = "1.26.05";
> +
> +  src = fetchFromGitHub {
> +    owner = "Macaulay2";
> +    repo = "M2";
> +    rev = "release-${finalAttrs.version}";

```suggestion
    tag = "release-${finalAttrs.version}";
```
