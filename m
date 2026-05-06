From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-agent-acp: Actually set CLAUDE_CODE_EXECUTABLE
Date: Wed, 06 May 2026 14:13:31 +0000
Message-ID: <517063.c4388952054@nixpkgs.nixlore.dev>
In-Reply-To: <517063@nixpkgs.nixlore.dev>
References: <517063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517063#issuecomment-4388952054
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some thoughts that may be outside the scope of this PR: in home-manager’s `programs.claude-code`, claude-code gets wrapped to inject `plugin-dir`, this seems potentially incompatible with the current implementation?

**Update**: Maybe `claude-agent-acp.override { claude-code = config.programs.claude-code.finalPackage }` could work here?
