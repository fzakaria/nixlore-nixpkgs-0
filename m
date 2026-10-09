From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzip: 1.14 -> 1.15
Date: Fri, 09 Oct 2026 12:48:58 +0000
Message-ID: <565552.rc4230253841@nixpkgs.nixlore.dev>
In-Reply-To: <565552.rc4228617658@nixpkgs.nixlore.dev>
References: <565552@nixpkgs.nixlore.dev> <565552.rc4228617658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565552#discussion_r4230253841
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

Yeah, no worries. I just left the comment here as part of the `security-review` process as I wanted to leave the hint. I couldn't open the linked bugs.gnu.org link :-)
