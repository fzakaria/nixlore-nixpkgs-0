From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: add versionCheckHook
Date: Thu, 14 Aug 2025 13:47:10 +0000
Message-ID: <433674.r3120671790@nixpkgs.nixlore.dev>
In-Reply-To: <433674@nixpkgs.nixlore.dev>
References: <433674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433674#pullrequestreview-3120671790
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR adds version checking capabilities to the ClickHouse package by integrating the `versionCheckHook` mechanism. This ensures that the built ClickHouse binary correctly reports its version, providing an additional verification step during the build process.

- Adds `versionCheckHook` to the build dependencies
- Configures version checking with the `--version` argument
- Enables install checks to run the version verification

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
