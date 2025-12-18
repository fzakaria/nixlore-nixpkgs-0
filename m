From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] treewide: remove all-packages.nix overrides of packages defined in by-name (A-C)
Date: Thu, 18 Dec 2025 09:23:16 +0000
Message-ID: <469771.rc2630247196@nixpkgs.nixlore.dev>
In-Reply-To: <469771.patch.1a0a0ef0abe8@nixpkgs.nixlore.dev>
References: <469771@nixpkgs.nixlore.dev> <469771.patch.1a0a0ef0abe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469771#discussion_r2630247196
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
> @@ -1,14 +1,24 @@
> [...]
> +      elixir = self.elixir_1_16;
> +      rebar3 = self.rebar3WithPlugins {
> +        plugins = with self; [ pc ];
> +      };
> +    }
> +  );
> +in
> +beamPackages'.mixRelease rec {

```suggestion
beamPackages.mixRelease rec {
```
