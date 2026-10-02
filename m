From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python313: 3.13.15 -> 3.13.16; python314: 3.14.7 -> 3.14.8
Date: Fri, 02 Oct 2026 15:48:57 +0000
Message-ID: <569174.c5956028416@nixpkgs.nixlore.dev>
In-Reply-To: <569174@nixpkgs.nixlore.dev>
References: <569174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569174#issuecomment-5956028416
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a flaky Django test with these Python patches picked (I didn't check if it existed before), you might be interested in:

* https://github.com/NixOS/nixpkgs/pull/569264#issuecomment-5955988691

Not sure if it's this test specifically, or if Django's test cleanup is racy in general, making all its tests flaky.
