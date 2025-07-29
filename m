From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.esbenp.prettier-vscode: don't block local module
Date: Tue, 29 Jul 2025 12:20:35 +0000
Message-ID: <429239.c3132237745@nixpkgs.nixlore.dev>
In-Reply-To: <429239@nixpkgs.nixlore.dev>
References: <429239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429239#issuecomment-3132237745
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I don't understand; in what way does this PR cause the extension not to work out of the box? As I mentioned in the PR description, this extension already comes with a bundled version of Prettier in its `node_modules` folder. I've tested it on both macOS and NixOS to confirm that it still works out of the box without this `package.json` modification.

What am I missing?
