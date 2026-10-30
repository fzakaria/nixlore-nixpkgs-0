From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semgrep: fix `semgrep-core` patchelf and pin mcp
Date: Fri, 30 Oct 2026 19:25:16 +0000
Message-ID: <580821.r5717640345@nixpkgs.nixlore.dev>
In-Reply-To: <580821@nixpkgs.nixlore.dev>
References: <580821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580821#pullrequestreview-5717640345
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

~Use `python3Packages.overrideScope` instead.~
EDIT: Never mind, this is not a top-level package. So the only way to fix this is by supporting mcp v2 or pinning mcp in top-level packages that depend on semgrep.
