From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: add assertion for nftables ruleset flushing
Date: Thu, 24 Sep 2026 15:36:22 +0000
Message-ID: <561928.c5817223607@nixpkgs.nixlore.dev>
In-Reply-To: <561928@nixpkgs.nixlore.dev>
References: <561928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561928#issuecomment-5817223607
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem ideal, especially with no way to opt out. It only happens if nftables is reloaded, which I somewhat expect to happen. Docker is also impacted by such things, but doesn't have assertions on this.

I use netbird on my router, where I want to flush such things, and don't mind have to restart netbird for it to work properly again.
