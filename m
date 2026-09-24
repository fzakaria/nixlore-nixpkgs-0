From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: add assertion for nftables ruleset flushing
Date: Thu, 24 Sep 2026 15:42:42 +0000
Message-ID: <561928.c5817324035@nixpkgs.nixlore.dev>
In-Reply-To: <561928@nixpkgs.nixlore.dev>
References: <561928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561928#issuecomment-5817324035
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would opt for reverting it, as I think it's not unique to netbird in general, asd any application that makes dynamic changes to your firewall is impacted. But of course it can be annoying to debug such things, which I assume was why it was initially added.
