From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperpyyaml: mark broken for ruamel-yaml 0.19
Date: Sat, 28 Feb 2026 09:00:33 +0000
Message-ID: <493996.c3976704894@nixpkgs.nixlore.dev>
In-Reply-To: <493996@nixpkgs.nixlore.dev>
References: <493996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493996#issuecomment-3976704894
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any top-level package, i.e., not in `python3Packages`, that (transitively) depends on hyperpyyaml should use overrideScope to pin ruamel-yaml to an old version.
