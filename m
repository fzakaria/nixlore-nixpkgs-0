From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 20:50:57 +0000
Message-ID: <537167.c4847809044@nixpkgs.nixlore.dev>
In-Reply-To: <537167@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#issuecomment-4847809044
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick review, @thiagokokada!

> Considering how much headaches this is giving me I think we need some tests for make_tmpdir function. Ensure that it cover all cases.

Happy to add tests, but it would help for you to share what test cases you have in mind. In my opinion, it would be sufficient to have a unit test that makes sure this function doesn't crash, and then a nixos integration test that makes sure we can actually deploy to a machine even when our tempdir is long.
