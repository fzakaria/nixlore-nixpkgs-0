From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boost: boost189 -> boost191
Date: Thu, 04 Jun 2026 17:45:37 +0000
Message-ID: <525607.c4624721460@nixpkgs.nixlore.dev>
In-Reply-To: <525607@nixpkgs.nixlore.dev>
References: <525607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525607#issuecomment-4624721460
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe could you give us a link to the breakage at Nix's issue tracker?

No link yet, I just tried building nix on this branch applied on my locally built staging and observed zone id IPv6 parsing breakage.

I guess if the update is urgent we can pin nix to 1.89 (or 1.90 if that passes the tests).

Will try to dig whether this is nix holding it wrong or if this is a legitimate boost regression (I suspect the latter).
