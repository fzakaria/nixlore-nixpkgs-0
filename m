From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Thu, 29 Oct 2026 13:23:10 +0000
Message-ID: <523922.rc4412836985@nixpkgs.nixlore.dev>
In-Reply-To: <523922.rc4412701487@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.rc4412701487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r4412836985
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-ps-rs/package.nix b/pkgs/by-name/gi/git-ps-rs/package.nix
> @@ -9,16 +9,17 @@
> [...]
> -    owner = "uptech";
> -    repo = "git-ps-rs";
> -    rev = finalAttrs.version;
> -    hash = "sha256-4lk6AHquWKgDk0pBaswbVShZbUDA3wO6cPakhrvrwac=";
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {
> +    url = "git://git.drewdeponte.com/git-ps-rs.git";

nevermind now i see: the arch package https://aur.archlinux.org/packages/git-ps-rs links too the official site (i think) https://git-ps.sh/ which links to https://drewdeponte.com/projects/#git-patch-stack which tells you the git repo name
