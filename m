From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libparse-python: init at 0-unstable-2025-12-15
Date: Sat, 20 Dec 2025 21:37:55 +0000
Message-ID: <471693.rc2637382196@nixpkgs.nixlore.dev>
In-Reply-To: <471693.r3601326557@nixpkgs.nixlore.dev>
References: <471693@nixpkgs.nixlore.dev> <471693.r3601326557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471693#discussion_r2637382196
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix

I don't think the yosys changes should be in this PR at all. `libparse-python` vendors its own Yosys to yoink two files essentially and nothing else.
