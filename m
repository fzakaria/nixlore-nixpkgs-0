From: "AkosSeres" <AkosSeres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: 0.14.9 -> 0.14.10
Date: Sat, 14 Nov 2026 20:17:16 +0000
Message-ID: <587313.c6883605038@nixpkgs.nixlore.dev>
In-Reply-To: <587313@nixpkgs.nixlore.dev>
References: <587313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587313#issuecomment-6883605038
X-GitHub-Login: AkosSeres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@notklea I'm sorry, I should have checked it right before merging, but I trusted the nixpkgs-review comment at the start of the thread.

The issue seems to be that #586742 was merged in the meantime, which broke the dependencies. I'll quickly prepare a PR that fixes the deps.
