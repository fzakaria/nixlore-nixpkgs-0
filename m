From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stylelint-lsp: remove pnpm_9's knownVulnerabilities, refactor
Date: Sun, 19 Jul 2026 16:46:01 +0000
Message-ID: <536260.c5016543196@nixpkgs.nixlore.dev>
In-Reply-To: <536260@nixpkgs.nixlore.dev>
References: <536260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536260#issuecomment-5016543196
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream updated the project to use latest pnpm 11 and updated the dependencies. Currently there are only 2 moderate vulnerabilities in dev dependencies, for a node project it's pretty good.

I made the necessary changes in https://github.com/NixOS/nixpkgs/pull/530554 which already tried to use pnpm 11 (but in the previous state it wasn't really mergable), I'll close this one.
