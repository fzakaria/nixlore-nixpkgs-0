From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Fri, 14 Aug 2026 11:29:17 +0000
Message-ID: <510274.rc3783283715@nixpkgs.nixlore.dev>
In-Reply-To: <510274.rc3783221439@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev> <510274.rc3783221439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#discussion_r3783283715
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stash/package.nix b/pkgs/by-name/st/stash/package.nix
> @@ -1,46 +1,56 @@
> [...]
> +      sourceRoot = "${src.name}/ui/v2.5";
> +
> +      pnpmDeps = fetchPnpmDeps {
> +        inherit (finalAttrs)
> +          pname
> +          sourceRoot
> +          ;
> +        fetcherVersion = 3;

so i have completely screwed up the code 🙈
you are welcome to post suggestions, i think i was too tired in the night to think straight, hopefully i will do better this afternoon 🙂
