From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] gtkmm2: drop
Date: Tue, 11 Aug 2026 23:58:38 +0000
Message-ID: <550819.rc3762606911@nixpkgs.nixlore.dev>
In-Reply-To: <550819.patch.be4be392138f@nixpkgs.nixlore.dev>
References: <550819@nixpkgs.nixlore.dev> <550819.patch.be4be392138f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550819#discussion_r3762606911
X-GitHub-Login: whispersofthedawn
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

`ingen` seems to build fine with `-Dgui=disabled`, which allows for dropping the `ganv` and `gtkmm2` dependencies. i don't feel strongly about keeping this, but just a note in case you'd like to.
