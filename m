From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: 26.2.1.2, 25.8.5.2 -> 26.2.5.2
Date: Thu, 01 Oct 2026 19:42:41 +0000
Message-ID: <551328.rc4159715997@nixpkgs.nixlore.dev>
In-Reply-To: <551328.rc3839893716@nixpkgs.nixlore.dev>
References: <551328@nixpkgs.nixlore.dev> <551328.rc3839893716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551328#discussion_r4159715997
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/update.sh b/pkgs/applications/office/libreoffice/update.sh
> @@ -31,16 +29,16 @@ mkdir -p "$(dirname $fname)/src-$variant"
>  cd "$(dirname $fname)/src-$variant"
>  
>  case $variant in
> -(fresh|still)
> +(stable)
>      # The pup command prints both fresh and still versions one after another, and
>      # we use either head -1 or tail -1 to get the right version, per the if elif
>      # above.

These lines do not exist (anymore) on `master`
