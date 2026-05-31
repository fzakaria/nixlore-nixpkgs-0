From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] lib: remove assertMsg, throwIf, and throwIfNot usage
Date: Sun, 31 May 2026 20:17:56 +0000
Message-ID: <524523.rc3330872607@nixpkgs.nixlore.dev>
In-Reply-To: <524523.rc3330484660@nixpkgs.nixlore.dev>
References: <524523@nixpkgs.nixlore.dev> <524523.rc3330484660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524523#discussion_r3330872607
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -46,7 +46,6 @@ let
>      setAttrByPath
>      substring
>      take
> -    throwIfNot

Good catch - fixed.
