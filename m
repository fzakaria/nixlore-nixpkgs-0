From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add optional Marketplace signature verification
Date: Thu, 30 Apr 2026 19:18:29 +0000
Message-ID: <482821.c4355505914@nixpkgs.nixlore.dev>
In-Reply-To: <482821@nixpkgs.nixlore.dev>
References: <482821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482821#issuecomment-4355505914
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cavebatsoftware looking good! A couple of nits:
1. Prefix the anthropic commits like this: `vscode-extensions.anthropic.claude-code: some brilliant change`. We use the package name as the prefix; you can use https://search.nixos.org/packages to verify a package name. 
2. You might do the same with `vscode` (in its own commit after adding the extensions) if that makes sense.

Here's the logic re: commits: "If this commit introduces a problem downstream, can I revert this one commit safely?" Also "is this commit self-contained and readable enough that someone can understand what I did?"
