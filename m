From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.wiktextract: init at 1.99.7-unstable-2026-03-26
Date: Sat, 28 Mar 2026 00:18:44 +0000
Message-ID: <441239.rc3003765616@nixpkgs.nixlore.dev>
In-Reply-To: <441239.patch.158756b2209c@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev> <441239.patch.158756b2209c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239#discussion_r3003765616
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wiktextract/default.nix b/pkgs/development/python-modules/wiktextract/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  nltk,
> +  pydantic,
> +  wikitextprocessor,
> +}:
> +
> +buildPythonPackage {
> +  pname = "wiktextract";
> +  version = "1.99.7-unstable-2025-09-08";

What's the reason for the unstable version?
