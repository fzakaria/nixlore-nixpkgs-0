From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: fix linux-sandbox
Date: Tue, 18 Nov 2025 19:27:05 +0000
Message-ID: <461754.c3549246011@nixpkgs.nixlore.dev>
In-Reply-To: <461754@nixpkgs.nixlore.dev>
References: <461754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461754#issuecomment-3549246011
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that bazel_8 will try to run `/bin/true` for `linux-sandbox` (`build --spawn_strategy=linux-sandbox` will request sandbox and fail as detection failed), now checking the fix and whether a test is possible to add
