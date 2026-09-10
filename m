From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scx-loader: 1.1.2 -> 1.1.3
Date: Thu, 10 Sep 2026 13:13:05 +0000
Message-ID: <561900.c5619247763@nixpkgs.nixlore.dev>
In-Reply-To: <561900@nixpkgs.nixlore.dev>
References: <561900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561900#issuecomment-5619247763
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an scx scheduler but a standalone launcher. Although the `scx.rustscheds` 1.1.3 update has been reverted in #556288, I believe the regression is not related to this. Changes related to specific version scx schedulers in this version were only flag syncs and support of `scx_mlfq`.
