From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Mon, 19 Jan 2026 21:28:41 +0000
Message-ID: <446307.c3770170050@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-3770170050
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it currently stable for testing or is there still work in progress ? I'd suggest toggling the Draft PR status when it isn't ready.

Two things are still under work:
1. The `infinite recursion error` needs to be fixed, but I'm a bit clueless
2. Cleanup:
  - [x] remove dead code
  - [x] clean up commits
  - [x] Replace the `cp` with `install`
