From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: vscode: fix ripgrep path for newer versions
Date: Sun, 08 Nov 2026 22:56:01 +0000
Message-ID: <585147.c6728315698@nixpkgs.nixlore.dev>
In-Reply-To: <585147@nixpkgs.nixlore.dev>
References: <585147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585147#issuecomment-6728315698
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In reply to https://github.com/NixOS/nixpkgs/pull/585147#pullrequestreview-5819937226: 

The original commit also updates `vscode.nix` from 1.119.0 to 1.122.1. Since `release-26.05` already ships VS Code 1.144.0, applying those changes would unnecessarily downgrade the package and replace its source hashes.

Edit: This is not longer true since https://github.com/NixOS/nixpkgs/pull/585279 .
