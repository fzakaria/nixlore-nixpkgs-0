From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tarball: generate packages.json in nix
Date: Wed, 10 Dec 2025 09:28:14 +0000
Message-ID: <451424.c3636151313@nixpkgs.nixlore.dev>
In-Reply-To: <451424@nixpkgs.nixlore.dev>
References: <451424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451424#issuecomment-3636151313
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turned into a function instead now, making it possible to use `nix-instantiate`, also split the change in `packages-config.nix` into a separate commit.

Would love to see a review soon.
