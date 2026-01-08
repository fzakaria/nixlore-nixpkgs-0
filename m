From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python314Packages.{sentence-transformers, llm, accelerate, llm-ollama, pydevd}: Python 3.14 fixes
Date: Thu, 08 Jan 2026 15:11:32 +0000
Message-ID: <477241.c3724314935@nixpkgs.nixlore.dev>
In-Reply-To: <477241@nixpkgs.nixlore.dev>
References: <477241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477241#issuecomment-3724314935
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure that the problem in llm was actually caused by a bug in sqlite that was already worked around in the llm package in #477234. @philiptaron we might want to undo disabling those tests?
