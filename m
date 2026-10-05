From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown-mcp: 0.1.5 -> 0.1.8
Date: Mon, 05 Oct 2026 18:24:16 +0000
Message-ID: <568835.c6000531503@nixpkgs.nixlore.dev>
In-Reply-To: <568835@nixpkgs.nixlore.dev>
References: <568835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568835#issuecomment-6000531503
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you please explain what you did here and for what reason?

0.1.8 moves to mcp 2 (`mcp>=2.1.1,<3.0.0`), but bumping `python3Packages.mcp` to 2.x would break most of its dependents, so this package opts in
