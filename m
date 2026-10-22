From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 22 Oct 2026 13:23:15 +0000
Message-ID: <569770.c6341842667@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6341842667
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks @OneDeuxTriSeiGo for reporting this. I opened a PR that adds libc to the `LD_LIBRARY_PATH`. A relatively small change. However, I can't test the change and would be happy if you could have a look and tell me if that fixes the issue. -> #577232

I only saw this after it merged into master but I tried switching my stuff over to the master branch and it does seem to have resolved the issue. Thank you very much. I have more to say but I'll reply over on the PR.
