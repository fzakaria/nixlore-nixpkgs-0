From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/labels: set maintainer labels from latest maintainer map
Date: Fri, 31 Oct 2025 13:42:16 +0000
Message-ID: <457243.c3473149351@nixpkgs.nixlore.dev>
In-Reply-To: <457243@nixpkgs.nixlore.dev>
References: <457243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457243#issuecomment-3473149351
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two failures for `Test / ... / compare` are expected and will need to be ignored before merge - they happen because the compare step from the target commit is still expecting the `githubAuthorId` argument, but the new workflow file doesn't provide it anymore. This will resolve itself after merge.
