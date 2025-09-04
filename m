From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Thu, 04 Sep 2025 08:13:26 +0000
Message-ID: <439528.c3252440673@nixpkgs.nixlore.dev>
In-Reply-To: <439528@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#issuecomment-3252440673
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what the process is.. but I think this needs to be removed too: [master/pkgs/top-level/python-aliases.nix#L515](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-aliases.nix#L515)

Good catch! So now I'm hesitating: it really is unmaintained indeed. It looks like it still works with current python version though. Should we add it back until it really breaks? Or should we disable the tests that depends on it (and open an issue on folium to ask for a removal of this dependencies)?
