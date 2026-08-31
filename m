From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart_0_16: use ThinLTO and 16 codegen units on aarch64
Date: Mon, 31 Aug 2026 15:29:31 +0000
Message-ID: <538609.c5480567723@nixpkgs.nixlore.dev>
In-Reply-To: <538609@nixpkgs.nixlore.dev>
References: <538609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538609#issuecomment-5480567723
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still needed? In #543775 the `maxSilent` was set to 4 hrs to address build failures/timeouts.

I checked build history on hydra on unstable. No build failures for 7 days.
