From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 14 Sep 2025 16:18:59 +0000
Message-ID: <442904.c3289663702@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-3289663702
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I glance at the Nix code, a couple of general recommendations:
1. PR titles adhere to the same conventions as commit titles, but they describe the summary of changes, if there are multiple commits. since maintainer additions never get represented, just copy your init commit's title
2. ~~i assume this PR only adds a package~~ nope, there's also a module, so keep all changes under ~~two~~ three commits: new maintainer -> new package -> new module. edits of newly added files don't deserve separate commits in the same PR, and each commit should function on its own and not depend on future ones
