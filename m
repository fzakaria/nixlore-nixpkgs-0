From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: preserve SSH_AUTH_SOCK in subprocess environment
Date: Sun, 15 Mar 2026 19:41:21 +0000
Message-ID: <500180.r3950581631@nixpkgs.nixlore.dev>
In-Reply-To: <500180@nixpkgs.nixlore.dev>
References: <500180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500180#pullrequestreview-3950581631
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This should have been fixed by the following PRs already:
https://github.com/NixOS/nixpkgs/pull/495610
https://github.com/NixOS/nixpkgs/pull/495617

If it doesn't, I want to understand you exactly use case, preferably post what you're trying to do with `--debug` flag so I can understand what the issue actually is.

Please don't use AI to write, because while the explanation is correct this fix is wrong (if we are really dropping `SSH_AUTH_SOCK`, we need to to also preserve other SSH environment variables, this is why the PRs above just preserve the whole user environment for commands running locally).
