From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove unused let in definitions
Date: Tue, 17 Nov 2026 16:49:06 +0000
Message-ID: <478796.r5941309201@nixpkgs.nixlore.dev>
In-Reply-To: <478796@nixpkgs.nixlore.dev>
References: <478796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478796#pullrequestreview-5941309201
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a glance there are multiple instances of lines not being deleted but replaced with a single whitesplace line. Is this intentional?

Also, I've found a number of empty `let` blocks. There's no downside for keeping them but removing will result in larger diff because nixfmt will reformat the underlying attr.
