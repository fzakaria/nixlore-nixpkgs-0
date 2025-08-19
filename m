From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubeconform: embed version into binary
Date: Tue, 19 Aug 2025 19:25:16 +0000
Message-ID: <435075.r3133562000@nixpkgs.nixlore.dev>
In-Reply-To: <435075@nixpkgs.nixlore.dev>
References: <435075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435075#pullrequestreview-3133562000
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR enhances the kubeconform package build configuration to embed the version information into the binary and reduce its size. Currently, the tool reports "development" when queried for its version, making it difficult to determine which version is installed.

- Adds ldflags to embed the version string into the binary using `-X main.version=v${version}`
- Includes standard Go linker flags `-s` and `-w` to strip debug symbols and reduce binary size

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
