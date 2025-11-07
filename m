From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.redshift-connector: 2.1.8 -> 2.1.9, fixes
Date: Fri, 07 Nov 2025 05:13:48 +0000
Message-ID: <459321.r3431679453@nixpkgs.nixlore.dev>
In-Reply-To: <459321@nixpkgs.nixlore.dev>
References: <459321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459321#pullrequestreview-3431679453
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think these tests are integration tests, or that they attempt to call to network. Yes, they are dealing with "forms", but all `requests.*` calls are mocked with pytest `mocker`. So they should work fine - except there's a bug in `pytest-mock` version we have in `master` atm.
