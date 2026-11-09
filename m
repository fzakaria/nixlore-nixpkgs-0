From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdxgen: 13.0.1 -> 13.7.0
Date: Mon, 09 Nov 2026 17:13:30 +0000
Message-ID: <568503.c6746445723@nixpkgs.nixlore.dev>
In-Reply-To: <568503@nixpkgs.nixlore.dev>
References: <568503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568503#issuecomment-6746445723
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the assumption here is Hydra's network will not be slow so no need to fix it?

No, this is simply not an issue anymore. Back when this was failing `pnpm_12` was at version `12.3.4`. Now, it's at `12.9.0`, which includes a [fix for fetching on slow connections](https://github.com/pnpm/pnpm/issues/14604). If this works on my slow network, I assume it will work for others.
