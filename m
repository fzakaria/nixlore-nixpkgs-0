From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.base64io: fix test_base64io_decode_readlines test
Date: Thu, 24 Sep 2026 17:57:24 +0000
Message-ID: <566228.c5819355591@nixpkgs.nixlore.dev>
In-Reply-To: <566228@nixpkgs.nixlore.dev>
References: <566228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566228#issuecomment-5819355591
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After further research, aws-encryption-sdk-cli is failing because it relies on an argparse feature that was removed in Python 3.14 (nesting mutually exclusive args, removed in [this PR](https://github.com/python/cpython/pull/127186)). Its failure to build isn't related to this PR.
