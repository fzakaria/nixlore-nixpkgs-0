From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Tue, 01 Sep 2026 01:54:40 +0000
Message-ID: <523922.rc3900071825@nixpkgs.nixlore.dev>
In-Reply-To: <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.patch.2548b95848b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r3900071825
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1363,7 +1363,6 @@
>    ./services/networking/ngircd.nix
>    ./services/networking/nix-serve.nix
>    ./services/networking/nix-store-gcs-proxy.nix
> -  ./services/networking/nixops-dns.nix

Not sure how long it was since this upstream was removed, but maybe it should have some sort of notice either way? `mkRemovedOptionModule` or a breaking changes release note?
