From: "knightpp" <knightpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-26.05] sunshine: 2026.516.143833 -> 2026.914.233613
Date: Wed, 11 Nov 2026 20:39:08 +0000
Message-ID: <566972.c6806619267@nixpkgs.nixlore.dev>
In-Reply-To: <566972@nixpkgs.nixlore.dev>
References: <566972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566972#issuecomment-6806619267
X-GitHub-Login: knightpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If sunshine looks like it hang on a headless setup, you should force `capture = kms` in the config, see https://github.com/SunshineStream/Sunshine/issues/6080#issuecomment-6806490653
