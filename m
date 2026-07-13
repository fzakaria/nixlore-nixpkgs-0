From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime4: plugin_host-3.8 crash
Date: Mon, 13 Jul 2026 13:37:08 +0000
Message-ID: <541440.c4958529154@nixpkgs.nixlore.dev>
In-Reply-To: <541440@nixpkgs.nixlore.dev>
References: <541440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541440#issuecomment-4958529154
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is [expected](https://github.com/NixOS/nixpkgs/pull/531298#issuecomment-4702340245), `plugin_host-3.8` does not work without `openssl_1_1`, which is why we marked the stable version as broken.

Ah okay, from the description of the PR that removed it, I thought it was just saying that plugins that use the 3.3 host would stop working, not that _all_ plugins would stop working.

I've worked around this by switching to `sublime4` from the stable channel for now. I'll wait until 4205+ comes out of dev.
