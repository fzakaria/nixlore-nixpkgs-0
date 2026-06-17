From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.claude-agent-sdk: add dependency on sniffio
Date: Wed, 17 Jun 2026 09:23:23 +0000
Message-ID: <532319.c4728097285@nixpkgs.nixlore.dev>
In-Reply-To: <532319@nixpkgs.nixlore.dev>
References: <532319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532319#issuecomment-4728097285
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far `anyio` is pulling but better to add it.

Is that true in all instances? We noticed a breakage in a downstream consumer of `claude-agent-sdk` after a nixpkgs update which included #487753

Perhaps it's only flagged with use of certain code paths.
