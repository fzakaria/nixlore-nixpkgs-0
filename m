From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Wed, 03 Dec 2025 13:27:36 +0000
Message-ID: <461327.c3606857936@nixpkgs.nixlore.dev>
In-Reply-To: <461327@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#issuecomment-3606857936
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My bad, I misunderstood that you thought about using config.SKIP_SYSTEMD. I'll add this and test !

I just implemented it on my end: https://github.com/arunoruto/flake/blob/9f95a5b4cdba7247c098c87c932015979ff0b40e/modules/nixos/services/hardware/beszel.nix

I had to make a few changes: https://github.com/arunoruto/flake/commit/9f95a5b4cdba7247c098c87c932015979ff0b40e
