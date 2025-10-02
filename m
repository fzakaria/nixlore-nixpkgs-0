From: "philpennock" <philpennock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nats: Shut down gracefully, and prevent automatic restart on deliberate stop
Date: Thu, 02 Oct 2025 17:17:44 +0000
Message-ID: <448023.c3362245623@nixpkgs.nixlore.dev>
In-Reply-To: <448023@nixpkgs.nixlore.dev>
References: <448023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448023#issuecomment-3362245623
X-GitHub-Login: philpennock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a Nix person, but as the person who tends to review the changes to the official example systemd configs: this looks good to me.  The values match those from `util/nats-server-hardened.service` example config in the nats-server repo.

At most, I'd add a comment or text pointing to this as a rationale.  Eg, around line 102 you link to the documentation.  It might be worth noting that the hardened service example is a useful reference for tracking.
