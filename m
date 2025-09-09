From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crush: 0.6.1 -> 0.7.7
Date: Tue, 09 Sep 2025 11:10:06 +0000
Message-ID: <441416.c3270201675@nixpkgs.nixlore.dev>
In-Reply-To: <441416@nixpkgs.nixlore.dev>
References: <441416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441416#issuecomment-3270201675
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, builds on both `aarch64-darwin` and `x86_64-linux`. Assume the change to `buildGo125Module` was necessary due to:

https://github.com/charmbracelet/crush/commit/6a4398ef69609ae0e4fde0b1a06e040c82bf860a: chore(go): upgrade to go 1.25 and enable GOEXPERIMENT=greenteagc (@andreynering)
