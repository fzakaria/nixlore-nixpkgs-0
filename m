From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-channel: substitute getent path in preSwitchCheck
Date: Wed, 03 Jun 2026 22:59:55 +0000
Message-ID: <527769.c4617405902@nixpkgs.nixlore.dev>
In-Reply-To: <527769@nixpkgs.nixlore.dev>
References: <527769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527769#issuecomment-4617405902
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Self-merging as a quick follow-up to the previous PR mentioned above to avoid getting command not found errors once this reaches a channel.

The checks didn't actually fail on the command not found error though (which is why I didn't notice this during testing), which is an issue with how we handle these pre-switch checks. I'll look into fixing that separately.
