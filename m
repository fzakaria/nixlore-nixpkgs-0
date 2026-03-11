From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-netgear-plus: init at 0.4.7
Date: Wed, 11 Mar 2026 18:40:00 +0000
Message-ID: <496282.rc2920256833@nixpkgs.nixlore.dev>
In-Reply-To: <496282.patch.26b342e265ae@nixpkgs.nixlore.dev>
References: <496282@nixpkgs.nixlore.dev> <496282.patch.26b342e265ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496282#discussion_r2920256833
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-netgear-plus/default.nix b/pkgs/development/python-modules/py-netgear-plus/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "py-netgear-plus";
> +  version = "0.4.7";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "foxey";
> +    repo = "py-netgear-plus";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
