From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dependency-track: 4.14.1 -> 4.14.2; include patch for node 22 support
Date: Tue, 07 Jul 2026 18:08:40 +0000
Message-ID: <539270.rc3538664039@nixpkgs.nixlore.dev>
In-Reply-To: <539270.patch.06177fed6ffd@nixpkgs.nixlore.dev>
References: <539270@nixpkgs.nixlore.dev> <539270.patch.06177fed6ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539270#discussion_r3538664039
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dependency-track/package.nix b/pkgs/by-name/de/dependency-track/package.nix
> @@ -13,28 +13,32 @@
> [...]
> +  version = "4.14.2";
>  
>    frontend = buildNpmPackage {
>      pname = "dependency-track-frontend";
>      inherit version;
>  
> -    # TODO: pinned due to build error on node 22
> -    nodejs = nodejs_20;

You removed nodejs dep completely, instead pin it to upstream version
