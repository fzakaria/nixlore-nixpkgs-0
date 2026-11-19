From: "vinylen" <vinylen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-rook-ceph: 0.9.6 -> 0.10.0
Date: Thu, 19 Nov 2026 06:05:54 +0000
Message-ID: <589250.c7001243746@nixpkgs.nixlore.dev>
In-Reply-To: <589250@nixpkgs.nixlore.dev>
References: <589250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589250#issuecomment-7001243746
X-GitHub-Login: vinylen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [Darwin review build](https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44432946576/job/135254762269) compiled successfully, but the sandbox denied the local HTTP listener in `Test_completeLogTarget`. I prepared a [one-commit fix](https://github.com/vinylen/nixpkgs/commit/71e11e8a84db2ec2c6813aaa9ee1923a0a1bbba8) based on this PR's head. It enables local networking in the Darwin sandbox and keeps all tests enabled. I checked that the Darwin derivation has both settings enabled, but I do not have a macOS builder to verify the fix.

Could a Nixpkgs committer apply that commit to this PR? GitHub denied my push to the bot branch. @yzhou216, could you rerun the sandboxed `aarch64-darwin` build after the commit is applied?
