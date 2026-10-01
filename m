From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-mcp: 0.7.4 -> 0.9.1
Date: Thu, 01 Oct 2026 15:54:22 +0000
Message-ID: <569057.c5935174488@nixpkgs.nixlore.dev>
In-Reply-To: <569057@nixpkgs.nixlore.dev>
References: <569057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569057#issuecomment-5935174488
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol There is a new test `test/release-workflow.test.cjs` that seems to test the upstream CI and breaks when sandboxed. What would be idiomatic here, deleting that one test in `precheck`?
