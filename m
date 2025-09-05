From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sshwifty: init module and test
Date: Fri, 05 Sep 2025 01:29:44 +0000
Message-ID: <437851.rc2323898392@nixpkgs.nixlore.dev>
In-Reply-To: <437851.rc2320820837@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev> <437851.rc2320820837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851#discussion_r2323898392
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sshwifty.nix b/nixos/tests/web-apps/sshwifty.nix

That seems good to me. Usually tests use Python scripts directly, but I see no reason why that shouldn't be allowed. If the test in that commit passes, then it seems good to merge.
