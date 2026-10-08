From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-functional-tests` fails to build if Git has `withBreakingChanges = true`
Date: Thu, 08 Oct 2026 15:14:45 +0000
Message-ID: <571765.c6063000445@nixpkgs.nixlore.dev>
In-Reply-To: <571765@nixpkgs.nixlore.dev>
References: <571765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571765#issuecomment-6063000445
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably most relevant change would be the default branch name -- which was fixed on nix master recently. As mentioned in the email thread, sha256 support is the big one (and it's not clear to me whether the timeline is sensible, it'll be a bit before libgit2 support is widely available) and currently we'd are entirely blocked on libgit2 2.0 release which still hasn't been cut.
