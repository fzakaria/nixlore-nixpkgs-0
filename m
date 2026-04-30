From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Thu, 30 Apr 2026 19:20:54 +0000
Message-ID: <482821.c4355518612@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4355518612
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The signature process works fine, but only on Darwin systems with disabled sandbox - `relaxed` and `enabled` would require more work.

FYI, Hydra builds all Darwin packages with the sandbox off. Having something work on a restricted sandbox is nice, but not required for Darwin. (`nix` itself doesn't build in a restricted sandbox on Darwin.)
