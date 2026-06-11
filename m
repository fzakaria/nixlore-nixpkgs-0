From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation/nixos-containers: malformed characters for IPv6 address
Date: Thu, 11 Jun 2026 14:50:12 +0000
Message-ID: <530543.c4681840715@nixpkgs.nixlore.dev>
In-Reply-To: <530543@nixpkgs.nixlore.dev>
References: <530543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530543#issuecomment-4681840715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this specific case, parsing the addresses is not even needed: it's enough to split the string at `/` and separate address and prefix length.
I'll reuse the code for IPv4, though it would be good to fix the function.
