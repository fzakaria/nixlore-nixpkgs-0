From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/nixpkgs-vet: try to fix race
Date: Sat, 18 Oct 2025 17:25:53 +0000
Message-ID: <453191.c3418679902@nixpkgs.nixlore.dev>
In-Reply-To: <453191@nixpkgs.nixlore.dev>
References: <453191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453191#issuecomment-3418679902
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'll see the error on almost all buildbot-nix eval logs (which uses nix-eval-jobs), e.g. https://buildbot.nix-community.org/#/builders/26/builds/7182/steps/2/logs/stdio

Well, this example is a *warning*, though - not an error. That's the odd case here. Normally Nix wants to retry on these errors, IIUC, so they appear as warnings or "error (ignored)" or so. But none of that in the nixpkgs-vet case. Thus, I think, these are actually different.
