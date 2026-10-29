From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Thu, 29 Oct 2026 13:56:44 +0000
Message-ID: <523922.rc4413225146@nixpkgs.nixlore.dev>
In-Reply-To: <523922.rc4412701487@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.rc4412701487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r4413225146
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

> > probably just like many moving off of GitHub
> 
> very true 🤣 (#580361 for example, see profile at https://github.com/nwithan8)

yeah. i myself host all my stuff mainly on https://git.kybe.xyz/2kybe3 too. basically just using github for nix and some mirrors ig :-)
