From: "khankul" <khankul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] xray: 25.10.15 -> 26.2.6
Date: Wed, 18 Feb 2026 16:37:28 +0000
Message-ID: <490761.c3921861610@nixpkgs.nixlore.dev>
In-Reply-To: <490761@nixpkgs.nixlore.dev>
References: <490761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490761#issuecomment-3921861610
X-GitHub-Login: khankul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can someone that is using xray comment ?

I don't use allowInsecure, but I think they deprecated it in favor of pinning self-signed certs when they're needed. Xray is a security tool meant to circumvent statewide firewalls like GFW, so using this feature in prod has always been discouraged for safety reasons.
