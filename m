From: "gid-commit" <gid-commit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-policy-agent: add gid-commit as maintainer
Date: Sun, 05 Jul 2026 09:17:09 +0000
Message-ID: <538618.c4885512900@nixpkgs.nixlore.dev>
In-Reply-To: <538618@nixpkgs.nixlore.dev>
References: <538618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538618#issuecomment-4885512900
X-GitHub-Login: gid-commit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac @nlewo

Hi there! I am looking to help maintain the `opa` package - the build broke [on hydra](https://hydra.nixos.org/job/nixpkgs/unstable/open-policy-agent.aarch64-darwin/all?page=2) since `v1.9.0` (September last year) and the mergebot was unable to bump it. [This PR](https://github.com/NixOS/nixpkgs/pull/525667/changes) includes a fix (thanks @kevinastone!), which I tested locally and would like to merge to `master` to unblock the bot. The current `nixpkgs` version is stuck on `v1.6.2` (from May 2026).
