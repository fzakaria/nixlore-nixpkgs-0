From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Fix response file escaping
Date: Wed, 18 Nov 2026 23:41:08 +0000
Message-ID: <516579.c6994933635@nixpkgs.nixlore.dev>
In-Reply-To: <516579@nixpkgs.nixlore.dev>
References: <516579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516579#issuecomment-6994933635
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in general, I think more information can go in code comments and less in commit messages. I think the new state is more interesting than the change --- while

- "previously we did `printf %q` and that didn't work" (to paraphrase) is about old vs new and therefore would go in the commit message
- "manually doing this instead of something like `printf %q` to be locale-agnostic, matching how GCC and Clang parse this" (to paraphrase) is "stateless" (it is not talking about what we did before, but what the reader might expect us to do instead) and therefore is worthy of code comments.
