From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnissa-horizon-client: Use correct hash format in update script
Date: Mon, 30 Nov 2026 21:02:25 +0000
Message-ID: <588922.rc4745447769@nixpkgs.nixlore.dev>
In-Reply-To: <588922.rc4745348702@nixpkgs.nixlore.dev>
References: <588922@nixpkgs.nixlore.dev> <588922.rc4745348702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588922#discussion_r4745447769
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnissa-horizon-client/update.sh b/pkgs/by-name/om/omnissa-horizon-client/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -p curl -p jq -p common-updater-scripts -i bash
> +#!nix-shell -p curl -p jq -p common-updater-scripts -i bash -p nix

Huh... good point
