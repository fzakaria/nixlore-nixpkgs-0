From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openai: 2.33.0 -> 2.41.1
Date: Sun, 21 Jun 2026 10:19:57 +0000
Message-ID: <520204.rc3448249698@nixpkgs.nixlore.dev>
In-Reply-To: <520204.patch.041650c87f71@nixpkgs.nixlore.dev>
References: <520204@nixpkgs.nixlore.dev> <520204.patch.041650c87f71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520204#discussion_r3448249698
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
> @@ -51,14 +51,14 @@
>  
>  buildPythonPackage rec {

We could migrate this to `finalAttrs` whilst we're here (as I've done in the linked `openai-agents` PR).
