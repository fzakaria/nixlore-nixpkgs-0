From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/pdns-recursor: cover forwarding, DNSSEC, and ACL options
Date: Wed, 26 Aug 2026 09:27:25 +0000
Message-ID: <556464.c5423300277@nixpkgs.nixlore.dev>
In-Reply-To: <556464@nixpkgs.nixlore.dev>
References: <556464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556464#issuecomment-5423300277
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is way overkill and can probably become a maintenance burden, particularly so for DNSSEC.

The NixOS module is mostly just forwarding options to the underlying yaml settings file, so I don't think it make sense to 
do much more that some quick sanity checks. Whether the pdns-recursor daemon is actually behaving to the spec should be up to upstream to test.
