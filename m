From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangowc: init at 0.10.5
Date: Thu, 13 Nov 2025 15:43:15 +0000
Message-ID: <446756.rc2523967830@nixpkgs.nixlore.dev>
In-Reply-To: <446756.patch.5fc0dd04b662@nixpkgs.nixlore.dev>
References: <446756@nixpkgs.nixlore.dev> <446756.patch.5fc0dd04b662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446756#discussion_r2523967830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mangowc/package.nix b/pkgs/by-name/ma/mangowc/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "mangowc";
> +  version = "0.10.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "DreamMaoMao";
> +    repo = "mangowc";
> +    rev = "${finalAttrs.version}";

```suggestion
    tag = finalAttrs.version;
```
tag makes sure we only fetch tags and not branches named the same by accident
