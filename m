From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Mon, 15 Jun 2026 13:48:13 +0000
Message-ID: <492436.rc3413951435@nixpkgs.nixlore.dev>
In-Reply-To: <492436.rc3406869343@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev> <492436.rc3406869343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#discussion_r3413951435
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/update.sh b/pkgs/by-name/au/authentik/update.sh
> @@ -0,0 +1,190 @@
> [...]
> +
> +authentikVersion=
> +clientgoVersion=
> +while getopts "?ha:c:" opt; do
> +  case "$opt" in
> +  a) authentikVersion=$OPTARG;;
> +  c) clientgoVersion=$OPTARG;;
> +  *) show_help; exit 0;;

Fixed in the new branch.
