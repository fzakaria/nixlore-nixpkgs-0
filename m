From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytestCheckHook: reduce parentheses for -m and -k options
Date: Sat, 19 Jul 2025 12:59:47 +0000
Message-ID: <426649.c3092339100@nixpkgs.nixlore.dev>
In-Reply-To: <426649@nixpkgs.nixlore.dev>
References: <426649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426649#issuecomment-3092339100
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To keep supporting things like `[ "foo and bar" ]`, we should decide whether to add parenthesis based on whether the element contains space characters.
