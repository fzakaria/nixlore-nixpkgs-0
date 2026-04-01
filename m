From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbase91: init at 0.3.3
Date: Wed, 01 Apr 2026 15:26:00 +0000
Message-ID: <504524.r4045044760@nixpkgs.nixlore.dev>
In-Reply-To: <504524@nixpkgs.nixlore.dev>
References: <504524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504524#pullrequestreview-4045044760
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a new Nix package definition for the `libbase91` C library, intended to build/install shared + static libraries, headers, and (per PR description) manpage documentation.

**Changes:**
- Introduces `pkgs/by-name/li/libbase91/package.nix` to fetch `douzebis/base91` and build `libbase91.so` / `libbase91.a`.
- Installs `base91.h` into `$out/include` and libraries into `$out/lib`.
- Sets package metadata (homepage, changelog, license, maintainers, platforms).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
