From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gtkmm2: drop
Date: Wed, 12 Aug 2026 19:10:22 +0000
Message-ID: <550819.rc3769539432@nixpkgs.nixlore.dev>
In-Reply-To: <550819.rc3762606911@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev> <550819.rc3762606911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819#discussion_r3769539432
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/ingen/package.nix b/pkgs/by-name/in/ingen/package.nix
> @@ -1,75 +0,0 @@
> [...]
> -    python3
> -    python3.pkgs.wrapPython
> -  ];
> -
> -  buildInputs = [
> -    boost
> -    ganv
> -    gtkmm2

Nice catch, thanks. Added it back with GUI disabled :)
