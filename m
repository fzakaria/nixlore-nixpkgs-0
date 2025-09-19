From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.callHackageDirect: add optional candidate attribute
Date: Fri, 19 Sep 2025 12:04:16 +0000
Message-ID: <444084.c3311936209@nixpkgs.nixlore.dev>
In-Reply-To: <444084@nixpkgs.nixlore.dev>
References: <444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444084#issuecomment-3311936209
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess if you have a slow connection just get `pkgs.nixfmt` and run it on the file you touched. The default `shell.nix` downloads a excessive amount of things.
