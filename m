From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 05:08:23 +0000
Message-ID: <447265.c3349998627@nixpkgs.nixlore.dev>
In-Reply-To: <447265@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#issuecomment-3349998627
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think npm package is better than binary package because it is more convenient to add patches for my own usage.
Also this will reuse nodejs runtime binaries with other apps.

*large diffs between versions* do not exist, see [diff 1.0.127-> 2.0.0](https://github.com/NixOS/nixpkgs/commit/36f336a5ae69bca3b59502dc4b7b71f89ec7aa17.diff)
