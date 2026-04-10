From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 10 Apr 2026 23:51:07 +0000
Message-ID: <494583.rc3067171864@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.d767cd1c72f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3067171864
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/README.md b/pkgs/by-name/ce/ceph/README.md
> @@ -0,0 +1,75 @@
> [...]
> +          {
> +            patches ? [ ],
> +            ...
> +          }:
> +          {
> +            patches = patches ++ [
> +              # your patch goes here
> +              (final.fetchurl {

Just for me to understand: Does `final.` have `fetchurl` even though it's not in the ceph scope, or should this be `globalFinal.fetchurl`?
