From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.aider-chat
Date: Thu, 17 Jul 2025 00:21:47 +0000
Message-ID: <425560.c3081924190@nixpkgs.nixlore.dev>
In-Reply-To: <425560@nixpkgs.nixlore.dev>
References: <425560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425560#issuecomment-3081924190
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The snipped in this thread points to two https connection failures too right ? 

Yes. A third-party file they were using for testing is no longer available.

> I do agree that the failures including tree sitter output do seem to point like a version incompatibility issue.

I'm not so sure about that. Is this a test failure or a general runtime failure. @siriobalmelli can you provide a way to see the runtime (non-test) failure?
