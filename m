From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: blacklistedKernelModules add `nova_core`
Date: Tue, 23 Dec 2025 15:38:26 +0000
Message-ID: <473603.r3608471596@nixpkgs.nixlore.dev>
In-Reply-To: <473603@nixpkgs.nixlore.dev>
References: <473603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473603#pullrequestreview-3608471596
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds the `nova_core` kernel module to the list of blacklisted modules in the NVIDIA hardware configuration to prevent conflicts with the proprietary NVIDIA drivers.

- Adds `nova_core` to the blacklisted kernel modules list in alphabetical order

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
