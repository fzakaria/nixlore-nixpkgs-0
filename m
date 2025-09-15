From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable more flaky tests
Date: Mon, 15 Sep 2025 23:31:07 +0000
Message-ID: <443250.c3294319221@nixpkgs.nixlore.dev>
In-Reply-To: <443250@nixpkgs.nixlore.dev>
References: <443250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443250#issuecomment-3294319221
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of moving _all_ the tests into a `.tests.suite` passthru derivation?

Not sure, might be a good idea?

> And do we want to report these to upstream?

Probably, though the logs do not indicate any specific reasons as to why the tests fail. They just say they fail and then the test suite says that test has failed so all I know is they fail.
