From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 22 Dec 2025 13:44:24 +0000
Message-ID: <473262.rc2639923529@nixpkgs.nixlore.dev>
In-Reply-To: <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2639923529
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +        x86_64-linux = fetchurl {
> +          url = "https://eventsourcingdb.s3.fr-par.scw.cloud/eventsourcingdb-linux-amd64";
> +          sha256 = "sha256-FDr6mn1JiRG9jZNz+z+hAAyucM5AV1rmDuEZy5jZ82U=";
> +        };
> +
> +        aarch64-linux = fetchurl {
> +          url = "https://eventsourcingdb.s3.fr-par.scw.cloud/eventsourcingdb-linux-arm64";
> +          sha256 = "sha256-/ObI789jqkP4wnPIfq7TuRO/1DZmQdmzfH9AL8XA2C4=";

```suggestion
          hash = "sha256-/ObI789jqkP4wnPIfq7TuRO/1DZmQdmzfH9AL8XA2C4=";
```
