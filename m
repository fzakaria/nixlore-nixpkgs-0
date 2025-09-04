From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/sshwifty: init module and test
Date: Thu, 04 Sep 2025 04:51:17 +0000
Message-ID: <437851.rc2320820837@nixpkgs.nixlore.dev>
In-Reply-To: <437851.r3183408786@nixpkgs.nixlore.dev>
References: <437851@nixpkgs.nixlore.dev> <437851.r3183408786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437851#discussion_r2320820837
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/sshwifty.nix b/nixos/tests/web-apps/sshwifty.nix

Could we also test secrets in the test? Most of the module's complexity is gated behind the secret provisioning options. We can just write snakeoil secrets with `environment.etc` and check if they're being used for authentication.
