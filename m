From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.junit2html: 30.1.3 -> 31.1.3
Date: Sat, 16 May 2026 02:33:58 +0000
Message-ID: <520694.c4465193145@nixpkgs.nixlore.dev>
In-Reply-To: <520694@nixpkgs.nixlore.dev>
References: <520694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520694#issuecomment-4465193145
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fab @dotlambda — would either of you have a moment to review this? Upstream stopped publishing source distributions on PyPI so the package is currently broken for any new release; this switches to `fetchFromGitLab` against the upstream version tags, which is the path forward. Build + import-check pass on x86_64-linux. Thanks!
