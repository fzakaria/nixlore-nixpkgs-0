From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/nixos-containers: malformed characters for IPv6 address
Date: Thu, 20 Aug 2026 19:33:47 +0000
Message-ID: <530543.c5360742756@nixpkgs.nixlore.dev>
In-Reply-To: <530543@nixpkgs.nixlore.dev>
References: <530543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530543#issuecomment-5360742756
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll reuse the code for IPv4, though it would be good to fix the function.

As it is now, setting `localAddress6` to a string without `/` stores it in the networkd config with a `/32` prefix length, which is definitely wrong
