From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: facilitate using mainProgram on darwin
Date: Thu, 19 Feb 2026 19:43:13 +0000
Message-ID: <491451.rc2829814029@nixpkgs.nixlore.dev>
In-Reply-To: <491451.rc2829807767@nixpkgs.nixlore.dev>
References: <491451@nixpkgs.nixlore.dev> <491451.rc2829807767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491451#discussion_r2829814029
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -281,6 +283,7 @@ buildNpmPackage (finalAttrs: {
>      # Copy package contents
>      mkdir -p $out/Applications
>      cp -r app/staging/Zotero.app $out/Applications/
> +    makeWrapper $out/Applications/Zotero.app/Contents/MacOS/zotero $out/bin/zotero

[As noted above](https://github.com/NixOS/nixpkgs/pull/491451#issuecomment-3916634888) was just taking the most popular approach. Happy to make the change.
