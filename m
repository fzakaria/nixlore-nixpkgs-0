From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3, python3-bootstrap: enable strictDeps, enable structuredAttrs
Date: Wed, 12 Aug 2026 20:14:49 +0000
Message-ID: <552009.c5272297898@nixpkgs.nixlore.dev>
In-Reply-To: <552009@nixpkgs.nixlore.dev>
References: <552009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552009#issuecomment-5272297898
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strictdeps is default enable for python packages and instead of cut by a thousand needles I'd rather enable structuredattrs for all python packages at the same time and run it through python-updates.
