From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration-ng: wait for `NameOwnerChanged` after systemd `Reexecute`
Date: Sun, 14 Sep 2025 18:33:15 +0000
Message-ID: <442756.c3289763239@nixpkgs.nixlore.dev>
In-Reply-To: <442756@nixpkgs.nixlore.dev>
References: <442756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442756#issuecomment-3289763239
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@beviu thanks for this!! I left some comments, feel free to ignore until the PR is no longer a draft. Any idea as to why the test [here](https://github.com/nixos/nixpkgs/blob/88cef159e47c0dc56f151593e044453a39a6e547/nixos/tests/switch-test.nix#L751-L754) is not sufficient, since it passes on master?
