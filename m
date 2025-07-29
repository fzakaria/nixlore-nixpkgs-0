From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kbuild-standalone: init at 6.9
Date: Tue, 29 Jul 2025 03:50:30 +0000
Message-ID: <429183.rc2238358249@nixpkgs.nixlore.dev>
In-Reply-To: <429183.patch.3ee5d4c974aa@nixpkgs.nixlore.dev>
References: <429183@nixpkgs.nixlore.dev> <429183.patch.3ee5d4c974aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429183#discussion_r2238358249
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kbuild-standalone/package.nix b/pkgs/by-name/kb/kbuild-standalone/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "kbuild-standalone";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "WangNan0";
> +    repo = "kbuild-standalone";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
