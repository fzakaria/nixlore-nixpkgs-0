From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinder: init at 0.9.3
Date: Fri, 05 Dec 2025 11:16:01 +0000
Message-ID: <464976.rc2592327373@nixpkgs.nixlore.dev>
In-Reply-To: <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
References: <464976@nixpkgs.nixlore.dev> <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464976#discussion_r2592327373
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinder/package.nix b/pkgs/by-name/ci/cinder/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "cinder";
> +  version = "0.9.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "cinder";
> +    repo = "Cinder";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
