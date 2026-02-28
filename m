From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/rustc-wrapper: use explicit substitution instead of substituteAll
Date: Sat, 28 Feb 2026 14:11:38 +0000
Message-ID: <485294.c3977219606@nixpkgs.nixlore.dev>
In-Reply-To: <485294@nixpkgs.nixlore.dev>
References: <485294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485294#issuecomment-3977219606
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An argument for `replaceVars` would be that it that any missing substitutions cause a build failure, which is a nice feature to have.
