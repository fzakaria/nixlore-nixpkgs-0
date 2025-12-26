From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qbt_go: init at v2.2.0
Date: Fri, 26 Dec 2025 21:05:20 +0000
Message-ID: <474398.rc2648668799@nixpkgs.nixlore.dev>
In-Reply-To: <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
References: <474398@nixpkgs.nixlore.dev> <474398.patch.64132ec18748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474398#discussion_r2648668799
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbt_go/package.nix b/pkgs/by-name/qb/qbt_go/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +buildGoModule rec {
> +  pname = "qbt_go";
> +  version = "v2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "ludviglundgren";
> +    repo = "qbittorrent-cli";
> +    rev = "${version}";

```suggestion
    tag = "v${version}";
```
