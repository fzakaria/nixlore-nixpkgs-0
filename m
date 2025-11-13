From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add support for bash/zsh completions
Date: Thu, 13 Nov 2025 22:07:49 +0000
Message-ID: <458634.c3529911979@nixpkgs.nixlore.dev>
In-Reply-To: <458634@nixpkgs.nixlore.dev>
References: <458634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458634#issuecomment-3529911979
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, after speaking with BuildStream maintainers, the bug is down to Protobuf 33.0 causing tests to fail.

We'll need https://github.com/NixOS/nixpkgs/pull/461186 merged before this PR will pass CI. Once that's done, the issue should be resolved.
