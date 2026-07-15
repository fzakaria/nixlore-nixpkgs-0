From: "aatxe" <aatxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Wed, 15 Jul 2026 18:17:08 +0000
Message-ID: <511134.c4983905921@nixpkgs.nixlore.dev>
In-Reply-To: <511134@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#issuecomment-4983905921
X-GitHub-Login: aatxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I chose to use OpenSSL instead of BoringSSL. Upstream only uses BoringSSL because it's easier to vendor and build, but since we have OpenSSL there's no reason not to use it instead.

This is inaccurate, and I'm not sure where that idea came from. BoringSSL is used because there is a strong preference for the kinds of formally-verified cryptographic primitives that are present in BoringSSL, not because it's easier to vendor. The aim with that choice is to make the right decisions for people who wouldn't otherwise know better.

I can't stop you from just using OpenSSL instead, and maybe that makes the most sense for Nix – I can't make a call about really – but the reason for using BoringSSL is not "it's easier to vendor."
