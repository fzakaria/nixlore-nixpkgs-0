From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-mcp: init at 0.15.1
Date: Fri, 30 Oct 2026 22:10:19 +0000
Message-ID: <563759.c6534564059@nixpkgs.nixlore.dev>
In-Reply-To: <563759@nixpkgs.nixlore.dev>
References: <563759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563759#issuecomment-6534564059
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged it mostly for `zotero-cli` but I've confirmed that before we did not have `result/share` at all and now we have
```
share
└── skills
    └── zotero-mcp-server
        ├── annotate-paper
        │   └── SKILL.md
        └── zotero-cli
            ├── reference.md
            └── SKILL.md
```
