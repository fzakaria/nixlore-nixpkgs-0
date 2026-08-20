From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/nixos-containers: malformed characters for IPv6 address
Date: Thu, 20 Aug 2026 19:45:17 +0000
Message-ID: <530543.c5360859751@nixpkgs.nixlore.dev>
In-Reply-To: <530543@nixpkgs.nixlore.dev>
References: <530543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530543#issuecomment-5360859751
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, gkleen is right: `prefixLength = if hasPrefix then builtins.fromJSON prefix else 32;`. It should be 128 for IPv6.
