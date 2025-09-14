From: "CharlesAttend" <CharlesAttend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sun, 14 Sep 2025 16:32:08 +0000
Message-ID: <437992.c3289671634@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3289671634
X-GitHub-Login: CharlesAttend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a wip but working [package here](https://codeberg.org/nuko/walkure/src/commit/36af1fbf5f08e2c20e1c63f51a692daad82ce154/nix/packages/stremio-linux-shell.nix) in my personal config, if that's of use to anybody.

Thank you for your package ! 
It did work with my configuration, simply added `environment.systemPackages = with pkgs; [ (pkgs.callPackage ./packages/stremio-linux-shell.nix {}) ];` and rebuild switch
