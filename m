From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Thu, 05 Mar 2026 15:43:39 +0000
Message-ID: <485294.r3897619006@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#pullrequestreview-3897619006
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks fine. Might be nice to use `lib.escapeShellString` so values containing quotes would be handled currently, but that's not currently ever going to happen except in the case of a `sysroot` or `shell` override.

Reviewed-by: alyssais <alyssais@users.noreply.github.com>
