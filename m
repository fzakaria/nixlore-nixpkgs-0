From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare: add 10.rebuild-nixos-tests label
Date: Tue, 02 Sep 2025 17:33:35 +0000
Message-ID: <439255.r3177513350@nixpkgs.nixlore.dev>
In-Reply-To: <439255@nixpkgs.nixlore.dev>
References: <439255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439255#pullrequestreview-3177513350
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for working on this 💜

Yes, mentioning `staging` in the label sounds okay to me until we get a branch. It doesn’t hurt to send such changes to `staging` and kernel maintainers will know it doesn’t apply to them.

BTW, if you want GitHub to display the diff of stacked PRs more sensibly, you can push the first PR to a branch in the Nixpkgs repository, and then open a second PR that targets that PR’s branch. This will show only the additional commits compared to the first PR, and when the first PR is merged, the second PR will automatically adjust to target the first PR’s base branch instead. GitHub doesn’t have great support for this workflow, and it’s unfortunate that it requires the preemptive use of branches on the main repo, but it’s a better review experience than the commits being included in both PRs.
