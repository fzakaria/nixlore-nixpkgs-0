From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcptrace: drop
Date: Mon, 02 Feb 2026 01:09:39 +0000
Message-ID: <486092.rc2752209589@nixpkgs.nixlore.dev>
In-Reply-To: <486092.patch.952233b41331@nixpkgs.nixlore.dev>
References: <486092@nixpkgs.nixlore.dev> <486092.patch.952233b41331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486092#discussion_r2752209589
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1737,6 +1737,7 @@ mapAliases {
>    tclvfs = throw "'tclvfs' has been renamed to/replaced by 'tclPackages.tclvfs'"; # Converted to throw 2025-10-27
>    tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
>    tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
> +  tcptrace = throw "tcptrace has ben removed as it was broken and upstream is gone"; # Added 2026-02-02

Just a minor change since the build isn't broken as far as I can tell:

```suggestion
  tcptrace = throw "tcptrace has ben removed as its upstream is gone"; # Added 2026-02-02
```
