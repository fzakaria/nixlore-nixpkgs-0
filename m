From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr: remove unused and none existing input
Date: Sat, 10 Jan 2026 13:34:29 +0000
Message-ID: <478698.rc2678660359@nixpkgs.nixlore.dev>
In-Reply-To: <478698.rc2678590510@nixpkgs.nixlore.dev>
References: <478698@nixpkgs.nixlore.dev> <478698.rc2678590510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478698#discussion_r2678660359
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/antlr/4.nix b/pkgs/development/tools/parsing/antlr/4.nix
> @@ -8,9 +8,6 @@
>    ninja,
>    pkg-config,
>  
> -  # darwin only
> -  CoreFoundation ? null,
> -

No. https://github.com/NixOS/nixpkgs/pull/131271 can limit this kind of pattern for existing packages, but doesn't work for this case because we cannot differentiate it with an option. If you want to differentiate it robustly, you might want to introduce a type system, but that's another story
