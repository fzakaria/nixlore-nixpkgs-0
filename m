From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: use new cargo fetcher, 1.1.0 -> 4.2.0, modernize
Date: Wed, 01 Jul 2026 13:49:35 +0000
Message-ID: <487812.rc3506453216@nixpkgs.nixlore.dev>
In-Reply-To: <487812.patch.ef767014902d@nixpkgs.nixlore.dev>
References: <487812@nixpkgs.nixlore.dev> <487812.patch.ef767014902d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487812#discussion_r3506453216
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,30 @@
> [...]
>  
> -  cargoLock = {
> -    lockFile = ./Cargo.lock;
> -  };
> -
> -  postPatch = ''
> -    # src is missing Cargo.lock
> -    ln -s ${./Cargo.lock} Cargo.lock

You can also remove `pkgs/by-name/co/code2prompt/Cargo.lock` now.
