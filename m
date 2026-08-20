From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: skip `systemd-machine-id-commit` on nspawn containers
Date: Thu, 20 Aug 2026 10:11:10 +0000
Message-ID: <554436.c5354485820@nixpkgs.nixlore.dev>
In-Reply-To: <554436@nixpkgs.nixlore.dev>
References: <554436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554436#issuecomment-5354485820
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should fix this in systemd instead. I'm gonna chat with upstream.

This change would break things like testing first-boot semantics
