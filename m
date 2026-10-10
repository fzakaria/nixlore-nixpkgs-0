From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unxip: init at 3.3
Date: Sat, 10 Oct 2026 21:48:50 +0000
Message-ID: <509238.rc4239322123@nixpkgs.nixlore.dev>
In-Reply-To: <509238.patch.38dec4474843@nixpkgs.nixlore.dev>
References: <509238@nixpkgs.nixlore.dev> <509238.patch.38dec4474843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509238#discussion_r4239322123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unxip/package.nix b/pkgs/by-name/un/unxip/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "unxip";
> +  version = "3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "saagarjha";
> +    repo = "unxip";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
