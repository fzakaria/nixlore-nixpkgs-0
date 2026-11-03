From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.ghidra-delinker-extension: 0.9.2 -> 0.9.3
Date: Tue, 03 Nov 2026 11:12:49 +0000
Message-ID: <581155.c6602310721@nixpkgs.nixlore.dev>
In-Reply-To: <581155@nixpkgs.nixlore.dev>
References: <581155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581155#issuecomment-6602310721
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build needs sandbox = relaxed so that build failure for aarch64 Darwin is most likely expected.
