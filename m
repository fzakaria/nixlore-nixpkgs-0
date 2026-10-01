From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ddccontrol-db: 20260922 -> 20260928
Date: Thu, 01 Oct 2026 13:40:26 +0000
Message-ID: <568517.c5932654229@nixpkgs.nixlore.dev>
In-Reply-To: <568517@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517#issuecomment-5932654229
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see no reason for preferring to manually update the ddccontrol-dbgen rev over dynamically reading it from ddccontrol-db/.ci/ddccontrol-dbgen.rev. Are both choices possible or is one frowned upon?

No, if you'd read it from the source, that would be considered Import From Derivation (IFD), and that's disallowed on Hydra. see:

https://nixos.org/manual/nix/unstable/language/import-from-derivation
