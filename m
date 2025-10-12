From: "LHolten" <LHolten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sun, 12 Oct 2025 12:15:24 +0000
Message-ID: <448921.c3394284319@nixpkgs.nixlore.dev>
In-Reply-To: <448921@nixpkgs.nixlore.dev>
References: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921#issuecomment-3394284319
X-GitHub-Login: LHolten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around this problem temporarily by setting ` extraLegoRenewFlags = ["--ari-disable"];`
However, it looks like removing this option brings back the error.
