From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: Fix CI=1 leaking into nix-shell invocations.
Date: Sat, 27 Jun 2026 15:04:57 +0000
Message-ID: <535822.c4818598861@nixpkgs.nixlore.dev>
In-Reply-To: <535822@nixpkgs.nixlore.dev>
References: <535822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535822#issuecomment-4818598861
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch/PR a `hypothesis`-specific variable into that `_CI_VARS` list, such as `PYTHON_HYPOTHESIS_IN_CI`?

That would probably be the best solution.
