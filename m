From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Replace custom logger with python logging framework
Date: Fri, 22 May 2026 08:24:00 +0000
Message-ID: <509687.c4516939435@nixpkgs.nixlore.dev>
In-Reply-To: <509687@nixpkgs.nixlore.dev>
References: <509687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509687#issuecomment-4516939435
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be nice to land. We currently have log lines like this: https://github.com/NixOS/nixpkgs/blob/dd51e81af9226ee80e6f0891f4649e12ea15dfd0/nixos/lib/test-driver/src/test_driver/driver.py#L287, which happily render `AssertionErrors` to empty strings. No backtrace, not very helpful.
