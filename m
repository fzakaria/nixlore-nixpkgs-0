From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpv: don't use xorg package set
Date: Wed, 04 Feb 2026 17:10:16 +0000
Message-ID: <486969.c3848684721@nixpkgs.nixlore.dev>
In-Reply-To: <486969@nixpkgs.nixlore.dev>
References: <486969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486969#issuecomment-3848684721
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails because it also tries to evaluate the base branch to get a list of changed derivations.
