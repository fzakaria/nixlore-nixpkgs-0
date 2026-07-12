From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove redundant `lib.mkOption` calls
Date: Sun, 12 Jul 2026 14:31:50 +0000
Message-ID: <538431.r4680210945@nixpkgs.nixlore.dev>
In-Reply-To: <538431@nixpkgs.nixlore.dev>
References: <538431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538431#pullrequestreview-4680210945
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

These are not redundant. They verify/ensure that the overridden args are still valid option args.
