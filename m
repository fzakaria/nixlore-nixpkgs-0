From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: microsoft-edge: no active committer in meta.maintainers
Date: Mon, 01 Sep 2025 17:38:11 +0000
Message-ID: <439236.c3242996582@nixpkgs.nixlore.dev>
In-Reply-To: <439236@nixpkgs.nixlore.dev>
References: <439236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439236#issuecomment-3242996582
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For this particular package, I assume I could use [@NixOS/nixpkgs-merge-bot](https://github.com/orgs/NixOS/teams/nixpkgs-merge-bot) since it exists in `pkgs/by-name`, which can circumvent the requirement to a degree. If that flexibility can be accepted as part of these rules, then I'm okay with it, otherwise I'd be wary of making this a de-facto rule.

No, updates via r-ryantm + nixpkgs-merge-bot are not acceptable. They possibly introduce too much delay. This has been discussed before, for example in https://github.com/NixOS/nixpkgs/issues/415695#issuecomment-2962300511.
