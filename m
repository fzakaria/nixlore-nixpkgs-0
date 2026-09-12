From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimir-sleep: init at 2.0.0
Date: Sat, 12 Sep 2026 20:26:17 +0000
Message-ID: <559147.rc3997461589@nixpkgs.nixlore.dev>
In-Reply-To: <559147.patch.d345e34a456d@nixpkgs.nixlore.dev>
References: <559147@nixpkgs.nixlore.dev> <559147.patch.d345e34a456d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559147#discussion_r3997461589
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimir-sleep/package.nix b/pkgs/by-name/mi/mimir-sleep/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "mimir-sleep";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "FraioVeio";
> +    repo = "mimir";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
