From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 22 Dec 2025 13:29:02 +0000
Message-ID: <473262.rc2639886202@nixpkgs.nixlore.dev>
In-Reply-To: <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2639886202
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "eventsourcingdb";
> +  version = "1.2.0";
> +
> +  src =
> +    let
> +      srcs = {
> +        x86_64-linux = fetchurl {
> +          url = "https://eventsourcingdb.s3.fr-par.scw.cloud/eventsourcingdb-linux-amd64";

use Wayback Machine to get a versioned url
