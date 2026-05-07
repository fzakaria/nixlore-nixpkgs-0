From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Thu, 07 May 2026 14:47:04 +0000
Message-ID: <505103.r4244953436@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#pullrequestreview-4244953436
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading upstream changelogs:
- > Removed the pnpm server command https://github.com/pnpm/pnpm/pull/10463.

Do we just drop `pnpm_11.passthru.serve`?

- > Added pnpm ci command for clean installs https://github.com/pnpm/pnpm/pull/6100. The command runs pnpm clean followed by pnpm install --frozen-lockfile. Designed for CI/CD environments where reproducible builds are critical. Aliases: pnpm clean-install, pnpm ic, pnpm install-clean https://github.com/pnpm/pnpm/pull/11003.

For us using this looks like just a refactor change without technical benefits, but we could adapt it for clarity and being closer to npm's config hook.
