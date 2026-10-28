From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: drop/fix packages with 404 github repo
Date: Wed, 28 Oct 2026 19:07:03 +0000
Message-ID: <523922.rc4404920300@nixpkgs.nixlore.dev>
In-Reply-To: <523922.rc3900071825@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev> <523922.rc3900071825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922#discussion_r4404920300
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -1363,7 +1363,6 @@
>    ./services/networking/ngircd.nix
>    ./services/networking/nix-serve.nix
>    ./services/networking/nix-store-gcs-proxy.nix
> -  ./services/networking/nixops-dns.nix

done with `mkRemovedOptionModule`.
