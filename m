From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce kernelPackagesExtensions
Date: Wed, 08 Oct 2025 22:29:19 +0000
Message-ID: <448069.c3383443243@nixpkgs.nixlore.dev>
In-Reply-To: <448069@nixpkgs.nixlore.dev>
References: <448069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448069#issuecomment-3383443243
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27, I saw there were recently some updates to CONTRIBUTING.md for kernel contributions:

> Please note that changes to the Linux kernel are an exception to this rule. These PRs go to staging-nixos, see [the next section for more context](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-rebuilding-all-tests).

This PR doesn't affect any existing derivations, besides the updated test. In this case, would you like this PR to still target master or should I rebase to staging-nixos?
