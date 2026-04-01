From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] processing: Use jogl from nixpkgs
Date: Wed, 01 Apr 2026 19:04:25 +0000
Message-ID: <502018.rc3024067244@nixpkgs.nixlore.dev>
In-Reply-To: <502018.rc3020818252@nixpkgs.nixlore.dev>
References: <502018@nixpkgs.nixlore.dev> <502018.rc3020818252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502018#discussion_r3024067244
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix
> @@ -104,17 +71,6 @@ stdenv.mkDerivation rec {
> [...]
> -    ln -s ${flatlaf} app/lib/flatlaf.jar
> -    ln -s ${lsp4j} java/mode/org.eclipse.lsp4j.jar
> -    ln -s ${lsp4j-jsonrpc} java/mode/org.eclipse.lsp4j.jsonrpc.jar
> -    ln -s ${gson} java/mode/gson.jar
> -    unzip -qo ${jna} -d app/lib/
> -    mv app/lib/{jna-5.10.0/dist/jna.jar,}
> -    mv app/lib/{jna-5.10.0/dist/jna-platform.jar,}
> -

Done (though that didn't work exactly, I had to run `$(nix-build -A processing.mitmCache.updateScript)`)
