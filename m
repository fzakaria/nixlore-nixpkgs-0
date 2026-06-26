From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: Fix CI=1 leaking into nix-shell invocations.
Date: Fri, 26 Jun 2026 21:50:11 +0000
Message-ID: <535822.r4582945183@nixpkgs.nixlore.dev>
In-Reply-To: <535822@nixpkgs.nixlore.dev>
References: <535822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535822#pullrequestreview-4582945183
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The setup hook is needed for packages that use hypothesis in their test suite. I think it is possible to set a different env var for the same effect (will check tomorrow)
