From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildDotnetModule: disable IPv6 for darwin tests with local networking
Date: Thu, 26 Nov 2026 19:45:07 +0000
Message-ID: <592026.c7201922900@nixpkgs.nixlore.dev>
In-Reply-To: <592026@nixpkgs.nixlore.dev>
References: <592026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592026#issuecomment-7201922900
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think either of those should already work for SDK >= 9.0.2xx, because the builder's flag goes first, and last value has won since then. If you prefer, I could put in a guard, a derivation attribute, or something else to allow overrides on earlier SDK versions too though.
