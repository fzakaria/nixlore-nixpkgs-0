From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fromager: 0.59.0 -> 0.68.1; fix tests
Date: Wed, 29 Oct 2025 22:33:17 +0000
Message-ID: <456645.c3464560372@nixpkgs.nixlore.dev>
In-Reply-To: <456645@nixpkgs.nixlore.dev>
References: <456645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456645#issuecomment-3464560372
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole point of the test is checking the tool works with a wheel server (it then uses pypi as an example of such service).

I will just skip the tests since they can't work without network access. (And I'm not going to standup a wheel server and patch their test suite to make the tests pass.)
