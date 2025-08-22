From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Fri, 22 Aug 2025 15:00:27 +0000
Message-ID: <435781.c3214685759@nixpkgs.nixlore.dev>
In-Reply-To: <435781@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#issuecomment-3214685759
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Ah, my bad, I forgot to move one of my commits to this branch. I've now run `nix-eval-jobs --force-recurse ./nixos/release-small.nix`. There are three tests that eval error as unavailable on aarch64, but that's the same as on master.
