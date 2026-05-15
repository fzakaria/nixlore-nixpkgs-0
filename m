From: "joncorv" <joncorv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmrs-gui: init at 1.5.1
Date: Fri, 15 May 2026 06:16:21 +0000
Message-ID: <467311.c4457408660@nixpkgs.nixlore.dev>
In-Reply-To: <467311@nixpkgs.nixlore.dev>
References: <467311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467311#issuecomment-4457408660
X-GitHub-Login: joncorv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to nmrs-gui 1.5.1 and rebased on current master.

Tested:
- nix build .#nmrs on x86_64-linux
- nmrs-ui launches / basic smoke test
- GTK-initializing tests remain skipped with explanation

The package has active upstream demand and upstream has shipped several stable releases since this PR was opened. Could another committer review/merge if dotlambda is unavailable?
