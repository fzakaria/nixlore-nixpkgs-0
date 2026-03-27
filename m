From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn3: 25 -> 27
Date: Fri, 27 Mar 2026 11:16:45 +0000
Message-ID: <503803.rc3000413811@nixpkgs.nixlore.dev>
In-Reply-To: <503803.patch.4c6f13b25944@nixpkgs.nixlore.dev>
References: <503803@nixpkgs.nixlore.dev> <503803.patch.4c6f13b25944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503803#discussion_r3000413811
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
> @@ -23,29 +24,48 @@
> [...]
> +    repo = "fmt";
> +    tag = "11.2.0";
> +    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
> +  };
> +  libfmt-meson-patch = fetchurl {
> +    url = "https://wrapdb.mesonbuild.com/v2/fmt_11.2.0-1/get_patch";
> +    hash = "sha256-ZFvxwzWiRgi0s08W7RC5I3u7ATFIhmj7hkVCAiOeCGw=";
> +  };

Is there a way in which this could be fixed upstream so that we could directly provide `fmt_11` as a `buildInput`?

Not a blocker for the current PR, but I've previously had great experience with  @dsommers in #326623 working on the upstream patches, so it may be worth the effort
