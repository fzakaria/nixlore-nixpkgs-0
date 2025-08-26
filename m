From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: 1.38.2 -> 1.38.3
Date: Tue, 26 Aug 2025 07:49:08 +0000
Message-ID: <434825.c3223023000@nixpkgs.nixlore.dev>
In-Reply-To: <434825@nixpkgs.nixlore.dev>
References: <434825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434825#issuecomment-3223023000
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for linking the fix!

It looks like the bug I was trying to fix landed in 1.38.2 itself ([commit](https://github.com/aws-cloudformation/cfn-lint/commit/8a12cad52a2704501a329ff64bccbffa317a6d52)). But leaving this PR open anyway since it removes redundant skipped tests strings.
