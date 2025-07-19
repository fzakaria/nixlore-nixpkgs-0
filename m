From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 14:04:14 +0000
Message-ID: <426649.c3092368677@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092368677
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe there is a better way. For example, what would happen if we do (( a ) or ( b )) and not ( c ) and not ( d )? Maybe padding with spaces already works around the problem, but just an idea, didn't test.

Sounds like an excellent workaround (if it works).
