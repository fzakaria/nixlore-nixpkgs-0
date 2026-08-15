From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zingo-pc: init at 2.0.28-204
Date: Sat, 15 Aug 2026 16:43:27 +0000
Message-ID: <541239.rc3789789256@nixpkgs.nixlore.dev>
In-Reply-To: <541239.patch.ae27a4751bf2@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.patch.ae27a4751bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r3789789256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +  version = "2.0.18-159";
> +  tag = "zingo-pc-${version}";
> +  saplingSpendParams = fetchurl {
> +    url = "https://download.z.cash/downloads/sapling-spend.params";
> +    hash = "sha256-jkj/0jq7Ol/ZxViSBPMtnDEoWgS3gJa6QKebdWd+/BM=";
> +  };
> +  saplingOutputParams = fetchurl {
> +    url = "https://download.z.cash/downloads/sapling-output.params";

Please use that through web.archive.org
