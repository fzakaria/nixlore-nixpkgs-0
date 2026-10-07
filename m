From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throttled: 0.12.2 -> 0.13
Date: Wed, 07 Oct 2026 21:36:06 +0000
Message-ID: <569917.c6047328033@nixpkgs.nixlore.dev>
In-Reply-To: <569917@nixpkgs.nixlore.dev>
References: <569917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569917#issuecomment-6047328033
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reading the diff, i notice some heavily nested mocking context managers. You may be interested to learn about [Parenthesized context managers](https://docs.python.org/3.10/whatsnew/3.10.html#parenthesized-context-managers)
