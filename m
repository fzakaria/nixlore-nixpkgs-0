From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.meta-memcache: init at 2.0.2
Date: Sat, 18 Oct 2025 02:18:27 +0000
Message-ID: <453090.rc2441527781@nixpkgs.nixlore.dev>
In-Reply-To: <453090.patch.a23b29fe9787@nixpkgs.nixlore.dev>
References: <453090@nixpkgs.nixlore.dev> <453090.patch.a23b29fe9787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453090#discussion_r2441527781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meta-memcache-socket/default.nix b/pkgs/development/python-modules/meta-memcache-socket/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    repo = "meta-memcache-socket-py";
> +    rev = version;
> +    hash = "sha256-uPcuzi3fCC8XNJP43ObcSCn5vSgG0V0fx7cDSfQZIQg=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit src;
> +    name = "${pname}-${version}";

```suggestion
    inherit pname version src;
```
