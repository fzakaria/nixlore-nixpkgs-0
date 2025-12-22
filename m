From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventsourcingdb: init at 1.2.0
Date: Mon, 22 Dec 2025 12:42:51 +0000
Message-ID: <473262.rc2639766327@nixpkgs.nixlore.dev>
In-Reply-To: <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
References: <473262@nixpkgs.nixlore.dev> <473262.patch.f0a9b1032707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473262#discussion_r2639766327
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/eventsourcingdb/package.nix b/pkgs/by-name/ev/eventsourcingdb/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A purpose-built database for event sourcing";
> +    homepage = "https://eventsourcingdb.io/";
> +    changelog = "https://docs.eventsourcingdb.io/about-eventsourcingdb/changelog";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;

This licencing is concerning. Do they actually have a commercial license that is legally bound that we can link in here?
