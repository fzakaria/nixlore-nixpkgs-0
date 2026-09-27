From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Sun, 27 Sep 2026 17:35:13 +0000
Message-ID: <539430.c5858156451@nixpkgs.nixlore.dev>
In-Reply-To: <539430@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5858156451
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Thanks for the approval, and @greg-hellings, thanks for running `nixpkgs-review` on `aarch64-darwin`. The current head now has successful native Windows-on-ARM runtime testing, successful Darwin builds of all 19 affected packages, and all completed CI checks passing.

The two Darwin ofborg jobs have remained queued since August 26, but GitHub otherwise reports the PR as mergeable. Could you merge it when convenient, or let me know if anything else is still blocking it?
