From: "bglgwyng" <bglgwyng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tree-sitter: fix webUISupport build for 0.26.x
Date: Tue, 19 May 2026 04:03:49 +0000
Message-ID: <521237.c4484279298@nixpkgs.nixlore.dev>
In-Reply-To: <521237@nixpkgs.nixlore.dev>
References: <521237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521237#issuecomment-4484279298
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm aware of this issue, but I think it would be better as a separate issue.
> 
> Is there an existing issue I can refer to or would you be willing to make one?

I just found that we don't have wasi-sdk in nixpkgs. We can use binary releases in its GitHub repo, however I think it would be better package wasi-sdk from its source first.
