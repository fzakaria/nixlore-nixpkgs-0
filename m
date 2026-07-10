From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.54.0 -> 2.55.0
Date: Fri, 10 Jul 2026 20:32:39 +0000
Message-ID: <537119.c4939316780@nixpkgs.nixlore.dev>
In-Reply-To: <537119@nixpkgs.nixlore.dev>
References: <537119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537119#issuecomment-4939316780
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...the thing that makes the difference is adding `separateDebugInfo = true` to the minimal packaging code above. Likewise, removing it from the existing git packaging code means we don't see the extra output from the test.

I am *baffled* about how and why this makes a difference, but it definitely seems to!
