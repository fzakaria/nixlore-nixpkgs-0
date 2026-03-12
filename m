From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code: 2.1.70 -> 2.1.74
Date: Thu, 12 Mar 2026 07:25:46 +0000
Message-ID: <499165.c4044582877@nixpkgs.nixlore.dev>
In-Reply-To: <499165@nixpkgs.nixlore.dev>
References: <499165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499165#issuecomment-4044582877
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI failures are unrelated to this PR:
- **Lint / commits**: no actual lint error in logs, appears to be CI infra flakiness
- **Build / darwin: shell**: DNS resolution failure fetching `treefmt-nix` archive (`Could not resolve hostname`)
