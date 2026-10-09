From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzip: 1.14 -> 1.15
Date: Fri, 09 Oct 2026 09:23:25 +0000
Message-ID: <565552.rc4228617658@nixpkgs.nixlore.dev>
In-Reply-To: <565552.patch.e5441cffa62a@nixpkgs.nixlore.dev>
References: <565552@nixpkgs.nixlore.dev> <565552.patch.e5441cffa62a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565552#discussion_r4228617658
X-GitHub-Login: andir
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

FWIW it was also added to the upstream repo as https://cgit.git.savannah.gnu.org/cgit/gzip.git/commit/?id=b4ed8e73401968bcad749afb0e636dd3ec205ca7
