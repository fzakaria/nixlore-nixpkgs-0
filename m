From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.uix: init
Date: Fri, 23 Oct 2026 11:38:03 +0000
Message-ID: <577766.c6364000138@nixpkgs.nixlore.dev>
In-Reply-To: <577766@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766#issuecomment-6364000138
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, card-mod is broken? I think it's fine on my end? Though maybe I just accidentally removed all of my remaining uses of it.

It's not broken in the sense of not working anymore, but it introduces major performance degradation on the frontend in my case, and similar issues (e.g. flickering, constant re-computes) in the case of other people, see the repo's issues. (In my case, 3-5s wait time for any clicked button.)

We can also just keep it, but it does seem unmaintained, and uix is - as far as I can tell - a drop-in replacement.
