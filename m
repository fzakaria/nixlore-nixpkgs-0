From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castsponsorskip: init at 0.8.3, nixos/castsponsorskip: init
Date: Tue, 09 Jun 2026 21:11:18 +0000
Message-ID: <527757.rc3383874651@nixpkgs.nixlore.dev>
In-Reply-To: <527757.patch.2f78c99890b2@nixpkgs.nixlore.dev>
References: <527757@nixpkgs.nixlore.dev> <527757.patch.2f78c99890b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527757#discussion_r3383874651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/castsponsorskip/package.nix b/pkgs/by-name/ca/castsponsorskip/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  inherit version;
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "gabe565";
> +    repo = "CastSponsorSkip";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
