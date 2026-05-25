From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Mon, 25 May 2026 08:51:13 +0000
Message-ID: <523922.rc3297094862@nixpkgs.nixlore.dev>
In-Reply-To: <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r3297094862
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1319,7 +1319,6 @@
>    ./services/networking/ngircd.nix
>    ./services/networking/nix-serve.nix
>    ./services/networking/nix-store-gcs-proxy.nix
> -  ./services/networking/nixops-dns.nix

Commit title should be: `nixos/nixops-dns, nixops-dns: drop`
