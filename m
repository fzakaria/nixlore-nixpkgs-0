From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Thu, 19 Mar 2026 14:07:18 +0000
Message-ID: <500511.c4090399543@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#issuecomment-4090399543
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> scarab

It builds fine for me locally. It's crashing trying to create `XDG_CONFIG_HOME`, which is weird, shouldn't the nix sandbox normalize that?

> I'd also like to make sure some of these leaf packages are tested.

At least one of them (don't remember which one), did crash at runtime because some native library needed libx11, which is no longer in LD_LIBRARY_PATH. So yeah, all of them should be checked one by one I guess.
