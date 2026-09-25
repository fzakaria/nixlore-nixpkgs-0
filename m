From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: fix CVE-2026-96512
Date: Fri, 25 Sep 2026 07:03:31 +0000
Message-ID: <566451.c5828334223@nixpkgs.nixlore.dev>
In-Reply-To: <566451@nixpkgs.nixlore.dev>
References: <566451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566451#issuecomment-5828334223
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All that CONTRIBUTING.md has to say about what staging-nixos is for, [as of today](https://github.com/NixOS/nixpkgs/blob/eb704141fc3b0413db484261cbb4c56147826541/CONTRIBUTING.md#changes-causing-mass-rebuilds), is the following:

> Please note that changes to the Linux kernel are an exception to this rule. These PRs go to staging-nixos, see the next section for more context. [The next section does not provide any more information about the difference between staging and staging-nixos.]

If staging-nixos is for more than just changes to the Linux kernel, please document this, or don't be surprised when people don't know which branch to target. The last time I bumped sudo, `10.rebuild-nixos-tests` didn't exist and it was still okay for changes to sudo to go straight to master.
