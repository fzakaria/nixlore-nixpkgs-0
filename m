From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems: various small performance improvements
Date: Sun, 03 May 2026 11:50:46 +0000
Message-ID: <514493.rc3178065095@nixpkgs.nixlore.dev>
In-Reply-To: <514493.patch.acd5585a3ba8@nixpkgs.nixlore.dev>
References: <514493@nixpkgs.nixlore.dev> <514493.patch.acd5585a3ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514493#discussion_r3178065095
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -68,7 +69,7 @@ let
>      let
>        found = match "(.*)e?abi.*" x;
>      in
> -    if found == null then x else elemAt found 0;

Commit message says "elemAt foo null", but should say "elemAt foo 0".
