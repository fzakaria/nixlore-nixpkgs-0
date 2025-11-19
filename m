From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildstream: Add support for bash/zsh completions
Date: Wed, 19 Nov 2025 12:56:21 +0000
Message-ID: <458634.c3552557984@nixpkgs.nixlore.dev>
In-Reply-To: <458634@nixpkgs.nixlore.dev>
References: <458634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458634#issuecomment-3552557984
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I'm not sure how to approach this MR, as we need Protobuf 33.1 in unstable for the tests to pass.

https://github.com/NixOS/nixpkgs/pull/461186 adds that to `staging-next`, but I'm under the impression that'll end up in 25.11, not 25.05.
