From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.chromadb: update dependencies
Date: Thu, 29 Oct 2026 20:08:51 +0000
Message-ID: <580508.c6507163496@nixpkgs.nixlore.dev>
In-Reply-To: <580508@nixpkgs.nixlore.dev>
References: <580508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580508#issuecomment-6507163496
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`seagoat` needs posthog (#578265) and `mcp_1`. Not in scope for this PR.

`crewai` failures are due to the sandbox not allowing network access. I'm seeing if we can land #565450
