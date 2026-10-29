From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Thu, 29 Oct 2026 13:40:51 +0000
Message-ID: <523922.rc4413033066@nixpkgs.nixlore.dev>
In-Reply-To: <523922.rc4412701487@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.rc4412701487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r4413033066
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

probably just like many moving off of GitHub (due too them selling data to ai companies as far as i understand). Should be fine no matter what tho as it's his official site.
