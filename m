From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] xorg-server: 21.1.22 -> 21.1.23
Date: Tue, 02 Jun 2026 17:46:03 +0000
Message-ID: <527038.r4412234671@nixpkgs.nixlore.dev>
In-Reply-To: <527038@nixpkgs.nixlore.dev>
References: <527038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527038#pullrequestreview-4412234671
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built `xorg-server` on x86_64-linux and aarch64-linux, as well as `nixosTests.xfce` and `nixosTests.lxqt` on x86_64-linux. Also tested basic xfce usage in a VM, and everything seems to work.

Once this is merged and reaches staging-26.05 via periodic merges, #527213 should be backported to staging-26.05 as well to drop the rebuild avoidance for `xvfb`.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
