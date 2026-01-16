From: "goloroden" <goloroden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Fri, 16 Jan 2026 06:26:28 +0000
Message-ID: <473262.rc2697161863@nixpkgs.nixlore.dev>
In-Reply-To: <473262.rc2696771810@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.rc2696771810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2697161863
X-GitHub-Login: goloroden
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

As said in my comment in the main discussion – we are going to offer versioned download links in the (more or less near) future. Is this a blocker, or could we proceed for now with a url that just points to `latest`?

Regarding the question if there are any examples of using Docker images: I'm not sure if I got your question right, but a basic example is in the documentation of the image on Docker Hub itself (see https://hub.docker.com/r/thenativeweb/eventsourcingdb), and besides that there are more examples in EventSourcingDB's documentation (see https://docs.eventsourcingdb.io/getting-started/installing-eventsourcingdb/).
