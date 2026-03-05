From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Thu, 05 Mar 2026 10:53:08 +0000
Message-ID: <485294.c4004189777@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#issuecomment-4004189777
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's only one way though, `replaceVars` checks for missing and unused substitutions, and substitute doesn't care if there are any `@tokens@` left?

Anyway, I'm testing a `substitute`-based fix, will force push once I've got that sorted.
