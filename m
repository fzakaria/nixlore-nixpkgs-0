From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aider-chat: 0.85.1 -> 0.85.2, fix tree-sitter query
Date: Thu, 17 Jul 2025 05:46:52 +0000
Message-ID: <425990.c3082638305@nixpkgs.nixlore.dev>
In-Reply-To: <425990@nixpkgs.nixlore.dev>
References: <425990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425990#issuecomment-3082638305
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review!

1. IIRC, `aider-chat-playwright` has been broken for a while. I'm glad to see the PR fixes the Playwright builds. `aider-chat-playwright` should work again once this is merged, without requiring any further changes.

2. Oops, I missed that `py-tree-sitter@v0.25.0` has already been released. However, this won't fix the build automatically, since `aider` still needs a patch to work with v0.25.0.
