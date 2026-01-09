From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armitage: fix build with jdk17 + gradle_8
Date: Fri, 09 Jan 2026 08:15:04 +0000
Message-ID: <478322.r3642841750@nixpkgs.nixlore.dev>
In-Reply-To: <478322@nixpkgs.nixlore.dev>
References: <478322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478322#pullrequestreview-3642841750
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes the Armitage build failure caused by the switch to Gradle 8 in Nixpkgs. Gradle 8.x requires Java 17 or newer for its build daemon, which was causing crashes with the previous `jdk11` configuration.

- Switched build-time Java environment from `jdk11` to `jdk17` in `nativeBuildInputs`
- Maintained `jdk11` at runtime for application compatibility per upstream requirements

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
