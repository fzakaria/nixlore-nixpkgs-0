From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isabelle-components.isabelle-linter: update to latest
Date: Mon, 26 Oct 2026 14:15:29 +0000
Message-ID: <577821.rc4378237002@nixpkgs.nixlore.dev>
In-Reply-To: <577821.patch.68ead6cf21c7@nixpkgs.nixlore.dev>
References: <577821@nixpkgs.nixlore.dev> <577821.patch.68ead6cf21c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577821#discussion_r4378237002
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/components/isabelle-linter.nix b/pkgs/by-name/is/isabelle/components/isabelle-linter.nix
> @@ -7,21 +7,15 @@
>  
>  stdenvNoCC.mkDerivation rec {

Would be nice to remove the rec
