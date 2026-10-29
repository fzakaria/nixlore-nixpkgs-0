From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vscode: 1.142.0 -> 1.144.0
Date: Thu, 29 Oct 2026 13:04:01 +0000
Message-ID: <580502.c6497442944@nixpkgs.nixlore.dev>
In-Reply-To: <580502@nixpkgs.nixlore.dev>
References: <580502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580502#issuecomment-6497442944
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In reply to https://github.com/NixOS/nixpkgs/pull/580502#pullrequestreview-5697982553:

The cherry-pick required resolving a conflict because release-26.05 has VS Code 1.119.0 instead of the upstream commit's base version 1.142.0.

I kept the stable branch's existing x86_64-darwin hash and used the updated hashes, version and rev from the upstream commit. The patch only contains changes to pkgs/applications/editors/vscode/vscode.nix.
