From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tree-sitter: fix webUISupport build for 0.26.x
Date: Wed, 20 May 2026 12:20:59 +0000
Message-ID: <521237.c4498326526@nixpkgs.nixlore.dev>
In-Reply-To: <521237@nixpkgs.nixlore.dev>
References: <521237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521237#issuecomment-4498326526
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just found that we don't have wasi-sdk in nixpkgs. We can use binary releases in its GitHub repo, however I think it would be better package wasi-sdk from its source first.

Did you see what I cited in my original comment? Other nixpkgs contributors believe we don't need wasi-sdk, we just need to incorporate `wasi-libc` or something which is already packaged.
