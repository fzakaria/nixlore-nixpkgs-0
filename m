From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aider-chat: 0.85.1 -> 0.85.2, fix tree-sitter query
Date: Fri, 25 Jul 2025 22:10:35 +0000
Message-ID: <425990.c3120526658@nixpkgs.nixlore.dev>
In-Reply-To: <425990@nixpkgs.nixlore.dev>
References: <425990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425990#issuecomment-3120526658
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until https://github.com/NixOS/nixpkgs/pull/425432 I think I would have to revert this (just the part where you add the `QueryCursor` patch) in https://github.com/NixOS/nixpkgs/pull/428417, because we're reverting the `py-tree-sitter` update due to causing too much issues.
