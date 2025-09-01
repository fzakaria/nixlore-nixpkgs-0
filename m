From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rbw: 1.13.2 -> 1.14.1
Date: Mon, 01 Sep 2025 14:03:32 +0000
Message-ID: <439196.rc2314054463@nixpkgs.nixlore.dev>
In-Reply-To: <439196.r3173812667@nixpkgs.nixlore.dev>
References: <439196@nixpkgs.nixlore.dev> <439196.r3173812667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439196#discussion_r2314054463
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -77,7 +77,10 @@ rustPlatform.buildRustPackage rec {
>      homepage = "https://crates.io/crates/rbw";
>      changelog = "https://git.tozt.net/rbw/plain/CHANGELOG.md?id=${version}";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ albakham ];
> +    maintainers = with lib.maintainers; [
> +      albakham
> +      jasonxue1

Maintainers must be declared in [`maintainers/maintainer.list.nix`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix). Please follow the [Maintainers' README](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) to add your entry there.
