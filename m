From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: fix find expression in preInstall, move libdenort.so to its own output
Date: Mon, 17 Aug 2026 09:00:16 +0000
Message-ID: <548804.rc3795038885@nixpkgs.nixlore.dev>
In-Reply-To: <548804.patch.8564bda760ed@nixpkgs.nixlore.dev>
References: <548804@nixpkgs.nixlore.dev> <548804.patch.8564bda760ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548804#discussion_r3795038885
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -43,6 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    outputs = [
>      "out"
>      "denort"
> +    "libdenort"

any point having it in it's own output rather than with `denort`?
just curious
