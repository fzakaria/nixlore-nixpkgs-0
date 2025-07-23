From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 2.0.0 -> 2.0.1
Date: Wed, 23 Jul 2025 10:43:10 +0000
Message-ID: <427049.c3106945640@nixpkgs.nixlore.dev>
In-Reply-To: <427049@nixpkgs.nixlore.dev>
References: <427049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427049#issuecomment-3106945640
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work!

I was working on an update myself and ran into the same issue with the Git version generation. Your approach however is a lot more pragmatic and practical than what I have been trying.

I find the way upstream is (ab)using CMake frustrating, although I can see that it’s difficult to achieve want they need in a clean manner without an actual package manager, which CMake clearly is not.

I’ll check that the package builds cleanly on Linux.
