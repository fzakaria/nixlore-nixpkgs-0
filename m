From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.toml-edit: move NIX_LDFLAGS into env for structuredAttrs
Date: Mon, 23 Mar 2026 13:02:25 +0000
Message-ID: <502567.c4110448110@nixpkgs.nixlore.dev>
In-Reply-To: <502567@nixpkgs.nixlore.dev>
References: <502567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502567#issuecomment-4110448110
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is confusing me a bit, `toml-edit` has `__structuredAttrs` enabled, so we do trigger some rebuilds, but that also means that `NIX_LDFLAGS` would not have been exported in the first place and I dont' see any Darwin failures on Hydra, so is the variable actually needed?
