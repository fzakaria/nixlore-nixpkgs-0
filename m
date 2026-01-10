From: "aleclearmind" <aleclearmind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr: remove unused and none existing input
Date: Sat, 10 Jan 2026 11:46:56 +0000
Message-ID: <478698.rc2678590510@nixpkgs.nixlore.dev>
In-Reply-To: <478698.patch.3b1d35a92a6d@nixpkgs.nixlore.dev>
References: <478698@nixpkgs.nixlore.dev> <478698.patch.3b1d35a92a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478698#discussion_r2678590510
X-GitHub-Login: aleclearmind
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

Is there a linter that can catch this kind of stuff?
