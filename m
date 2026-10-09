From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzip: 1.14 -> 1.15
Date: Fri, 09 Oct 2026 12:06:13 +0000
Message-ID: <565552.rc4229903998@nixpkgs.nixlore.dev>
In-Reply-To: <565552.rc4228617658@nixpkgs.nixlore.dev>
References: <565552@nixpkgs.nixlore.dev> <565552.rc4228617658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565552#discussion_r4229903998
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gzip/package.nix b/pkgs/by-name/gz/gzip/package.nix
> @@ -17,17 +17,17 @@
> [...]
> +    hash = "sha256-mqDMeA3sFWuCgoRIM7NCq3ywjCXSzZoYac3Q3zHe/0g=";
>    };
>  
>    patches = [
>      ./0001-Don-t-add-timestamps-when-GZIP_NO_TIMESTAMPS-is-set.patch
> -    ./CVE-2026-41991.patch
> -    ./CVE-2026-41992.patch
> +    # https://lists.gnu.org/archive/html/bug-gzip/2026-09/msg00032.html

yeah, the upstream repo is where I actually got the literal patch text from (cloning + `git format-patch`, as i mentioned in the description), I just couldn't actually load savannah's web ui at the time I was opening this PR since it seemed to be having some infra problems
