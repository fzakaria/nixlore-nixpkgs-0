From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Fri, 16 Jan 2026 03:56:11 +0000
Message-ID: <473262.rc2696778719@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2696771810@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2696771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2696778719
X-GitHub-Login: Atemu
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
> +          url = "https://web.archive.org/web/20251223112723/https://eventsourcingdb.s3.fr-par.scw.cloud/eventsourcingdb-linux-amd64";

https://github.com/NixOS/nixpkgs/issues/359366
