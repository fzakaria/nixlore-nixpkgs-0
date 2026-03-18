From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses: fix update script to handle new download page format
Date: Wed, 18 Mar 2026 01:57:47 +0000
Message-ID: <500896.rc2950425034@nixpkgs.nixlore.dev>
In-Reply-To: <500896.patch.7038374093d5@nixpkgs.nixlore.dev>
References: <500896@nixpkgs.nixlore.dev> <500896.patch.7038374093d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500896#discussion_r2950425034
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/update.sh b/pkgs/applications/editors/eclipse/update.sh
> @@ -1,31 +1,31 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i bash --pure -p curl cacert libxml2 yq nix jq
> -#! nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/3c7487575d9445185249a159046cc02ff364bff8.tar.gz
> +#! nix-shell -i bash --pure -p curl cacert libxml2 nix jq

can drop libxml2 ?
