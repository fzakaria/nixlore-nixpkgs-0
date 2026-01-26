From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redmine: symlink /run/redmine dirs in preStart
Date: Mon, 26 Jan 2026 19:32:30 +0000
Message-ID: <483102.c3801359865@nixpkgs.nixlore.dev>
In-Reply-To: <483102@nixpkgs.nixlore.dev>
References: <483102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483102#issuecomment-3801359865
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Glancing at the test, it looks like a very simple smoke test that ought to work on any arch. If the service can't start in this test, I don't think it can start on a real system either.

Well, I don't know what's wrong. The aarch64 tests never worked as far as I remember. Still, I don't see a reason why it shouldn't work. The aarch64 tests didn't work for another package, because the tests pulled in the x86 binaries on aarch64. Maybe it's the same problem here?
