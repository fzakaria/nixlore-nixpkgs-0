From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Sun, 12 Jul 2026 16:05:07 +0000
Message-ID: <541081.c4951844729@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4951844729
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the dynamic merge `builtins //` is the best way to keep `lib` a true superset of `builtins` without constant manual PRs and the inherit builtins boilerplate
The custom wrappers (ie `lib.trivial.functionArgs`) take precedence anyway

If there are reasons for that to not be the case, we could implement the unit test alternative I wrote in https://github.com/NixOS/nixpkgs/pull/541081#issue-4867680362
