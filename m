From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl: 1.34.3 -> 1.35.0
Date: Sat, 20 Dec 2025 10:43:45 +0000
Message-ID: <472603.r3601034923@nixpkgs.nixlore.dev>
In-Reply-To: <472603@nixpkgs.nixlore.dev>
References: <472603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472603#pullrequestreview-3601034923
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Kubelet flag `--pod-infra-container-image` has been without effect since Kubernetes v1.29 and now fully removed in v1.35. Hence, the nixos/kubernetes module is broken with version >=1.35 with that flag still in. If a nixpkgs committer sees this, I recommend merging #470971 and subsequently rebasing this PR with master; to get the nixos tests to pass here.
