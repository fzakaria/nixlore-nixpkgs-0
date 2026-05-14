From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telemt: skip flaky tests
Date: Thu, 14 May 2026 11:44:33 +0000
Message-ID: <519998.c4450374460@nixpkgs.nixlore.dev>
In-Reply-To: <519998@nixpkgs.nixlore.dev>
References: <519998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519998#issuecomment-4450374460
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to fix the Darwin failure, but I found that with only CI I can't iterate through the problems. Also, the Darwin failure should not be caused by just skipping tests in this PR, so I guess it's pre-existing.
