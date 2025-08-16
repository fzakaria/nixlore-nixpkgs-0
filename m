From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix tests in Darwin sandbox
Date: Sat, 16 Aug 2025 02:23:32 +0000
Message-ID: <431202.c3193268217@nixpkgs.nixlore.dev>
In-Reply-To: <431202@nixpkgs.nixlore.dev>
References: <431202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431202#issuecomment-3193268217
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that makes sense - that example is pretty illustrative. It seems like patching tests which fail in the sandbox (or disabling them, if that's not possible) should be preferred to setting a `sandboxProfile`. I'll update my open PRs to do this.
