From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wa-crypt-tools: init at 0.1.0
Date: Sat, 13 Dec 2025 22:47:53 +0000
Message-ID: <441555.r3574602588@nixpkgs.nixlore.dev>
In-Reply-To: <441555@nixpkgs.nixlore.dev>
References: <441555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441555#pullrequestreview-3574602588
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new package `wa-crypt-tools` version 0.1.0 to nixpkgs, which provides tools for managing WhatsApp encrypted backup files (.crypt12, .crypt14, and .crypt15).

Key changes:
- Introduces a Python application package built using `buildPythonApplication`
- Includes dependencies for cryptography (pycryptodomex), Java object handling (javaobj-py3), and protobuf support
- Uses setuptools-scm for building and relaxes protobuf version constraints

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
