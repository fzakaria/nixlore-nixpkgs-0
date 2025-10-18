From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sat, 18 Oct 2025 11:27:54 +0000
Message-ID: <436358.c3418286897@nixpkgs.nixlore.dev>
In-Reply-To: <436358@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#issuecomment-3418286897
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Related note: did gradleGen and wrapGradle need to be exposed? I've moved them to a let block, that is the only possible incompatibility but nothing was referencing them.)

FWIW I had been using `gradleGen` in [my NixOS config](https://github.com/msfjarvis/dotfiles/blob/71f59cee4c1a819b2ebe0cd1f6edefe265bef39d/modules/nixos/profiles/desktop/android-dev.nix#L54-L59) to be able to test pre-release versions of Gradle more easily, looks like there were [other people using this as well](https://github.com/search?q=path%3A*.nix%20gradleGen&type=code).

Edit: for anyone else who comes across this, [it was relatively easy to put back](https://github.com/msfjarvis/nixpkgs/commit/287a1ad0e1d7c01ffb5cb9946ee82d33d62c696b).
