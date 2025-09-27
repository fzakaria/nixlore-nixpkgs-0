From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nebula: enable reloadable configuration
Date: Sat, 27 Sep 2025 21:28:00 +0000
Message-ID: <444668.c3342058811@nixpkgs.nixlore.dev>
In-Reply-To: <444668@nixpkgs.nixlore.dev>
References: <444668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444668#issuecomment-3342058811
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Converting to draft until I can figure out tests, it looks like extending the existing nebula tests will be more work than expected.

Maybe we could add a second test for this instead of packing it into the existing test? Then it would be easier to write the reload test, and the existing test won't become even more complicated.
