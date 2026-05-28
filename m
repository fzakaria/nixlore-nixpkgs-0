From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: fix webUISupport build for 0.26.x
Date: Thu, 28 May 2026 20:32:01 +0000
Message-ID: <521961.c4567958821@nixpkgs.nixlore.dev>
In-Reply-To: <521961@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961#issuecomment-4567958821
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you help me understand where the relevant source code in https://github.com/tree-sitter/tree-sitter lies that [`98a9ae0` (this PR)](https://github.com/NixOS/nixpkgs/pull/521961/commits/98a9ae0b5a716b3ce1c26c641271df0370bfa27d) fixes?

This seems to work but I'd appreciate a review from someone who is more well versed in `wrapProgram` and adding prefixes and such to make sure it is done correctly.
