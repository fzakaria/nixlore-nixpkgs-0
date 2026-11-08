From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: warn on usage of mingw aliases
Date: Sun, 08 Nov 2026 15:41:39 +0000
Message-ID: <506402.rc4506773383@nixpkgs.nixlore.dev>
In-Reply-To: <506402.patch.eafa8f6878a6@nixpkgs.nixlore.dev>
References: <506402@nixpkgs.nixlore.dev> <506402.patch.eafa8f6878a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506402#discussion_r4506773383
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -368,11 +368,10 @@ rec {
>    };
>  
>    # mingw-64 back compat
> -  # TODO: Warn after 26.05, and remove after 26.11.

Let's keep "TODO: remove in 27.05" here
