From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] pkgs/desktops/xfce: move panel plugins to top-level
Date: Tue, 23 Dec 2025 15:07:14 +0000
Message-ID: <472595.c3686962612@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595#issuecomment-3686962612
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#473588 takes care the package in https://github.com/NixOS/nixpkgs/pull/472595#issuecomment-3677489023.

(I used `lib.warnOnInstantiate` instead of `lib.warn` in that PR per motivation in #355271, also I added the aliases outside the scope, and... sorry it will create some work for you to rebase this PR. I won't mind you doing all the aliases in a single commit if fixing-up 27 commits is too problematic)
