From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add dhcp test for ifstate
Date: Sun, 05 Oct 2025 14:17:34 +0000
Message-ID: <448268.r3302413037@nixpkgs.nixlore.dev>
In-Reply-To: <448268@nixpkgs.nixlore.dev>
References: <448268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448268#pullrequestreview-3302413037
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would rename this test to `hooks` as it does not tests some in nixpkgs or ifstate packaged dhcp functionality. (All dhcp related things are not reusable outside this test.)
