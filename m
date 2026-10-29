From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Thu, 29 Oct 2026 13:46:00 +0000
Message-ID: <523922.rc4413099083@nixpkgs.nixlore.dev>
In-Reply-To: <523922.rc4412701487@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.rc4412701487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r4413099083
X-GitHub-Login: ShadowRZ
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

> probably just like many moving off of GitHub

very true 🤣 (https://github.com/NixOS/nixpkgs/pull/580361 for example, see profile at https://github.com/nwithan8)
