From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka-{core,s3-encryption}: allow crypton 1.1
Date: Sun, 26 Jul 2026 14:24:03 +0000
Message-ID: <545908.c5083881813@nixpkgs.nixlore.dev>
In-Reply-To: <545908@nixpkgs.nixlore.dev>
References: <545908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545908#issuecomment-5083881813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be good to override core and encryption with `memory = self.ram` to avoid an unnecessary dependency.

Did that - and accidentally unbroke `amazonka-s3-encryption` along the way.
