From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows: move eval from push to queue
Date: Tue, 14 Oct 2025 13:22:13 +0000
Message-ID: <451926.c3401811164@nixpkgs.nixlore.dev>
In-Reply-To: <451926@nixpkgs.nixlore.dev>
References: <451926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451926#issuecomment-3401811164
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tangent question: as you do `uses: actions/checkout@someCommit`, can the same be done for `runs-on: ubuntu-24.04-arm`?

I have never seen image / commit references or hashes in `runs-on`. The [docs](https://docs.github.com/en/actions/how-tos/write-workflows/choose-where-workflows-run/choose-the-runner-for-a-job) don't mention it either. `runs-on` is a label based system, so I don't think what you're asking is possible.
