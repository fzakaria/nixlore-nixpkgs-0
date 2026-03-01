From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/binfmt: Avoid adding to extra-sandbox-paths with fixBinary
Date: Sun, 01 Mar 2026 05:46:06 +0000
Message-ID: <494593.c3979197495@nixpkgs.nixlore.dev>
In-Reply-To: <494593@nixpkgs.nixlore.dev>
References: <494593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494593#issuecomment-3979197495
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(nixpkgs-review is useless here but passes. The test evaluates and builds on x86_64-linux too. Likewise, `nixosTests.systemd-binfmt.basic.config.nodes.machine.nix.settings.extra-sandbox-paths` remains nonempty, so it doesn't break setting the path when it's necessary either.)
