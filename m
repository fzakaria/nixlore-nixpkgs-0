From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] POC: automated linting of nixpkgs with rules files
Date: Mon, 06 Oct 2025 18:38:42 +0000
Message-ID: <427098.r3306557461@nixpkgs.nixlore.dev>
In-Reply-To: <427098@nixpkgs.nixlore.dev>
References: <427098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427098#pullrequestreview-3306557461
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👍 for this. I believe that tree-sitter should indeed be used to implement AST-based checks. This will offer greater correctness compared to checks based on regular expressions (e.g., sed). As for nixf-diagnose, I think this tool should be used for semantic-related checks that require AST transformation, such as checks for liveness and builtins. Writing these checks using tree-sitter rules would be overly complex.
