From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framac: 31.0 -> 32.0
Date: Thu, 23 Apr 2026 14:17:52 +0000
Message-ID: <500387.c4305179760@nixpkgs.nixlore.dev>
In-Reply-To: <500387@nixpkgs.nixlore.dev>
References: <500387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500387#issuecomment-4305179760
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redianthus are you still working on this?

I tried updating and cleaning up the package here https://github.com/luc65r/nixpkgs/tree/pkg/framac. Some notes/questions:
- Should the package name be changed to `frama-c`?
- What was the purpose of `setupHook`?
- I think we should build Ivette in another package (WIP in my branch) instead of letting itself built upon first use

You can integrate my changes here if you want, or I can create another PR
