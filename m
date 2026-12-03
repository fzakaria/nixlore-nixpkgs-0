From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: support removable + variable dual install
Date: Thu, 03 Dec 2026 15:33:19 +0000
Message-ID: <594066.c7383341493@nixpkgs.nixlore.dev>
In-Reply-To: <594066@nixpkgs.nixlore.dev>
References: <594066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594066#issuecomment-7383341493
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated the ng installer. Also noticed an order of operations error that breaks secure boot, so I've expanded the test to cover that. All tests pass for both installers.
