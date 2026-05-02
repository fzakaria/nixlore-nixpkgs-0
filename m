From: "crbyxwpzfl" <crbyxwpzfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vncdotool: 1.2.0 -> 1.3.0
Date: Sat, 02 May 2026 12:48:27 +0000
Message-ID: <512872.c4363812781@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872#issuecomment-4363812781
X-GitHub-Login: crbyxwpzfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze wow thank you so much! for taking the time to explain this in such detail to me.

I was confused because in my alias I set `--impure` and then all tests pass.

I did look into your suggestions to patch `tests/functional/libvncserver.py`. But I do not feel comfortable to maintain such a patch for the official nixpkgs. And at least for me, although nice to have, the full end to end integration tests are not worth the effort. The unit tests are still verified.
