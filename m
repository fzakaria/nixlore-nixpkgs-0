From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 15:31:52 +0000
Message-ID: <449089.rc2616370518@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.124f225546d7@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.124f225546d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616370518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tccbox/default.nix b/pkgs/development/python-modules/tccbox/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir tinycc
> +    cp --recursive ${tinycc.out} tinycc/tcc_dist
> +    sed -i '/^[[:space:]]*build_tinycc()[[:space:]]*$/d' setup.py
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    wheel

```suggestion
```
that is a mistake in nix-init
