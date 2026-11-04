From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.mcp: 1.29.0 -> 2.2.0
Date: Wed, 04 Nov 2026 20:52:07 +0000
Message-ID: <575004.c6641814349@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004#issuecomment-6641814349
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a reason packages are being patched individually? Should I create a PR to fix with overrideScope all leaf packages that depend on python3Packages.fastmcp-slim at once?
