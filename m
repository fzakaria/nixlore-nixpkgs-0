From: "willfish" <willfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] variety: 0.8.13 -> 0.9.0-b1
Date: Mon, 02 Feb 2026 15:08:11 +0000
Message-ID: <477721.c3835700364@nixpkgs.nixlore.dev>
In-Reply-To: <477721@nixpkgs.nixlore.dev>
References: <477721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477721#issuecomment-3835700364
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #486304 — the move from `DistUtilsExtra.auto` to plain `setuptools` dropped the automatic `.desktop.in` processing. Added a `postInstall` step using `intltool-merge` to install it. Thanks for catching this @linsui.
