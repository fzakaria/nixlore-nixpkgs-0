From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/scanservjs: settings (host/port) ignored in v3.0.4
Date: Mon, 29 Dec 2025 13:29:47 +0000
Message-ID: <475043.c3696525238@nixpkgs.nixlore.dev>
In-Reply-To: <475043@nixpkgs.nixlore.dev>
References: <475043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475043#issuecomment-3696525238
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like #448697 removed [the patch](https://github.com/NixOS/nixpkgs/blob/659f0adbf0d169c298b4c97a3d9bedaef0fe1cb0/pkgs/by-name/sc/scanservjs/decouple-from-source-tree.patch) that makes `scanservjs` use Nix's configuration (the file still exists but is no longer applied).
