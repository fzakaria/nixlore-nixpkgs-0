From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: 2.20.0 -> 2.20.3
Date: Fri, 06 Mar 2026 14:54:27 +0000
Message-ID: <493762.rc2896213546@nixpkgs.nixlore.dev>
In-Reply-To: <493762.patch.8a453ec3b454@nixpkgs.nixlore.dev>
References: <493762@nixpkgs.nixlore.dev> <493762.patch.8a453ec3b454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493762#discussion_r2896213546
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
> @@ -32,7 +32,7 @@
>  
>  buildPythonPackage rec {

Use finalAttrs pls. See: https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370
