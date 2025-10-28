From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-sort-derives: init at 0.12.0
Date: Tue, 28 Oct 2025 11:32:44 +0000
Message-ID: <456417.rc2469186421@nixpkgs.nixlore.dev>
In-Reply-To: <456417.patch.b6d22e5e8f29@nixpkgs.nixlore.dev>
References: <456417@nixpkgs.nixlore.dev> <456417.patch.b6d22e5e8f29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456417#discussion_r2469186421
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-sort-derives/package.nix b/pkgs/by-name/ca/cargo-sort-derives/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "cargo-sort-derives";
> +  version = "0.10.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "lusingander";
> +    repo = "cargo-sort-derives";
> +    rev = "v${version}";
> +    sha256 = "sha256-Y8+/Qd3Z5D9JA4THGlPk1wia0UdC66Gmg4uzH2Auw70=";

```suggestion
    tag = "v${version}";
    hash = "sha256-Y8+/Qd3Z5D9JA4THGlPk1wia0UdC66Gmg4uzH2Auw70=";
```
