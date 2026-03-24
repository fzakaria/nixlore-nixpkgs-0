From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 24 Mar 2026 09:35:23 +0000
Message-ID: <478109.c4116714697@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-4116714697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another unresolved thing is that hydra.nixos.org currently doesn't have any machines with `uid-range`, so this generates jobs that get stuck in the queue forever.  (`nixosTests.nixos-test-driver.containers` and `nixosTests.test-containers-bittorrent`, currently)
