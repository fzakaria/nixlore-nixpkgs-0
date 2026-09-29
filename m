From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Tue, 29 Sep 2026 15:44:47 +0000
Message-ID: <510072.c5893613244@nixpkgs.nixlore.dev>
In-Reply-To: <510072@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#issuecomment-5893613244
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: found a related issue while testing FUSE-in-a-container on a sibling PR — https://github.com/NixOS/nixpkgs/pull/567691#issuecomment-5893459001. Doesn't affect this PR directly (this one already uses a real VM test node with `programs.fuse.enable`, not a container), but relevant context if a container-based approach is ever considered for FUSE-dependent suites: the Nix build sandbox has no `/dev/fuse` to bind into a nested `systemd-nspawn` container, so that only works with a genuine VM.
