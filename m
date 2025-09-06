From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfrida-core: init at 17.2.17
Date: Sat, 06 Sep 2025 13:38:48 +0000
Message-ID: <439737.r3192765762@nixpkgs.nixlore.dev>
In-Reply-To: <439737@nixpkgs.nixlore.dev>
References: <439737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439737#pullrequestreview-3192765762
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR adds a new package `libfrida-core` at version 17.2.17, which provides the Frida core library as a binary package. The package is necessary for building Frida language bindings and addresses the difficulty of packaging Frida from source due to its non-standard build system.

- Introduces binary distribution of libfrida-core for x86_64-linux and aarch64-linux platforms
- Implements a simple installation process that extracts and installs the static library and header file
- Provides proper metadata including license, maintainers, and platform support information

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
