From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.nspawn-interactive: use standard wait timeouts
Date: Tue, 03 Nov 2026 14:55:55 +0000
Message-ID: <578540.c6607088120@nixpkgs.nixlore.dev>
In-Reply-To: <578540@nixpkgs.nixlore.dev>
References: <578540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578540#issuecomment-6607088120
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, that seems to do the trick, nice!

Filed https://github.com/NixOS/nixpkgs/pull/582707 (with you being the co-author, of course).
I guess this PR also makes sense to be merged?

Also, https://github.com/NixOS/nixpkgs/pull/578939 might be sensible (perhaps with debug logs default off by default, even in tests, but no strong opinion yet).
