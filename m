From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: Link missing libfontconfig to fix font discovery
Date: Fri, 05 Sep 2025 13:58:49 +0000
Message-ID: <440428.r3189494766@nixpkgs.nixlore.dev>
In-Reply-To: <440428@nixpkgs.nixlore.dev>
References: <440428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440428#pullrequestreview-3189494766
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

Fixes font discovery issues in the warp-terminal package by linking the missing libfontconfig library using patchelf. This addresses issue #440398 where fonts were not being properly discovered by the application.

- Added a postFixup phase that uses patchelf to link libfontconfig.so.1 to the main warp binary
- Resolves font discovery problems referenced in upstream issue #5793

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
