From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mkSignedPackages: init
Date: Thu, 27 Aug 2026 18:51:13 +0000
Message-ID: <549373.c5443784881@nixpkgs.nixlore.dev>
In-Reply-To: <549373@nixpkgs.nixlore.dev>
References: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373#issuecomment-5443784881
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve moved the Nix library from https://github.com/NixOS/nixpkgs/pull/545457 into this PR, so it can be reviewed alongside the packages that utilize it. I also dropped the `.lib`, since it would behave weirdly with `lib.getLib` and seemed like unnecessary verbosity. No substantive changes otherwise.
