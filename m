From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Fri, 11 Sep 2026 15:13:53 +0000
Message-ID: <559690.rc3990566460@nixpkgs.nixlore.dev>
In-Reply-To: <559690.rc3930017707@nixpkgs.nixlore.dev>
References: <559690@nixpkgs.nixlore.dev> <559690.rc3930017707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559690#discussion_r3990566460
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix

There are a couple of test files outside `tests/` that fail on non-nvidia H/W. I've replaced the `enabledTestPaths` with a converse `disabledTestPaths` with commented entries instead. Hope this helps.
