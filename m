From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stylelint-lsp: remove pnpm_9's knownVulnerabilities, refactor
Date: Mon, 29 Jun 2026 23:03:22 +0000
Message-ID: <536260.c4838106991@nixpkgs.nixlore.dev>
In-Reply-To: <536260@nixpkgs.nixlore.dev>
References: <536260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536260#issuecomment-4838106991
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's the worst that could happen? someone runs it on a malicious css file and it crashes?

GHSA-w7jw-789q-3m8p and GHSA-4x5r-pxfx-6jf8 sound like they could cause more than a crash, but of course I don't know if stylelint-lsp is affected.
