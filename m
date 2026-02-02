From: "BadMomber" <BadMomber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 02 Feb 2026 18:08:04 +0000
Message-ID: <473262.rc2755620000@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2696771810@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2696771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2755620000
X-GitHub-Login: BadMomber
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

Should be okay now, I changed the links
