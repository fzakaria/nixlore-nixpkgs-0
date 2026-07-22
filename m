From: "s-celles" <s-celles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitignore: add AGENTS.md and CLAUDE.md
Date: Wed, 22 Jul 2026 07:01:30 +0000
Message-ID: <544374.c5042885057@nixpkgs.nixlore.dev>
In-Reply-To: <544374@nixpkgs.nixlore.dev>
References: <544374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544374#issuecomment-5042885057
X-GitHub-Login: s-celles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe an other approach could be to turn .gitignore into allowlist per default.

I mean something like 3 layers.

Layer 1
`*` for deny all 

Layer 2 for accepted directories and files
!accepted_dir/

Layer 3 with classical gitignore content
