From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airshipper: fix executable patchers and update dependencies
Date: Thu, 13 Aug 2026 22:50:42 +0000
Message-ID: <552298.c5287278369@nixpkgs.nixlore.dev>
In-Reply-To: <552298@nixpkgs.nixlore.dev>
References: <552298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552298#issuecomment-5287278369
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[I pushed three commits here](https://github.com/pbsds/nixpkgs/compare/97b862455f875f29524ff726ed2ee00e8bdb5c1e...airshipper-finalattrs/), demonstrating how one can use `finalAttrs` and `passthru` to make both `buildInputs` and `runtimeLibs` overrideable.
