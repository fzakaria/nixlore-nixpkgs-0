From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/vm: enable structuredAttrs for runInLinuxVM broke VMtesting
Date: Fri, 24 Apr 2026 11:32:18 +0000
Message-ID: <505925.c4312813245@nixpkgs.nixlore.dev>
In-Reply-To: <505925@nixpkgs.nixlore.dev>
References: <505925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505925#issuecomment-4312813245
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the removal of `__structuredAttrs = true;`: I can't seem to get the env variables to work in a 2-way compatible manner: `QEMU_OPTS` should live in `env`, but if I then disable `__structuredAttrs` I get eval errors `error: cannot coerce a set to a string: { QEMU_OPTS = «thunk»; }` - probably something to do with `overrideDerivation`?
