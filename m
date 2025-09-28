From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel, bazel_8: genrule doesn't support remote execution because of nix paths
Date: Sun, 28 Sep 2025 19:17:45 +0000
Message-ID: <445779.c3344138114@nixpkgs.nixlore.dev>
In-Reply-To: <445779@nixpkgs.nixlore.dev>
References: <445779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445779#issuecomment-3344138114
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First thought is: short-term using bazelisk/upstream bazel, potentially in FHS, can be an option, mid-term may be an option to build nixpkgs bazel in a way that takes bash from env, long-term is making some fixes on bazel side
