From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.mcp: use mcp_1 on incompatible dependents
Date: Thu, 05 Nov 2026 07:11:37 +0000
Message-ID: <583437.c6652060591@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437#issuecomment-6652060591
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review fails:
atopile, crewai: Were not building even before the mcp bump.
semgrep, aider-chat*: Errors not related to the changes.
whispers, swaggerhole, mobsf, route-detect: Fail caused by semgrep dependency.

None of these packages was building before this PR anyway.
