From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdxgen: 13.0.1 -> 13.7.0
Date: Mon, 09 Nov 2026 16:59:27 +0000
Message-ID: <568503.c6746119785@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503#issuecomment-6746119785
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on aarch64-darwin the pnpm deps hash was not reproducible

I encountered this before on my system. AFAIK, this happens on slow networks and increasing the timeout indeed works around it. This said, the fetching seems to work fine now, so I'm not gonna increase the timeout.
