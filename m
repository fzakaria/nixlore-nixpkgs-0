From: "MartenBE" <MartenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkslides: init at 2.0.21
Date: Sat, 03 Oct 2026 18:49:42 +0000
Message-ID: <568383.rc4174402594@nixpkgs.nixlore.dev>
In-Reply-To: <568383.rc4148083357@nixpkgs.nixlore.dev>
References: <568383@nixpkgs.nixlore.dev> <568383.rc4148083357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568383#discussion_r4174402594
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkslides/package.nix b/pkgs/by-name/mk/mkslides/package.nix

I've decided to go with `doCheck = false;` as all tests fail due to the way the pytest testing works upstream. It would need a rewrite of the upstream test suite, which is out of scope. Upstream, all tests are run each release including linting and more, so it is not needed to re-run them here in the Nix infrastructure.
