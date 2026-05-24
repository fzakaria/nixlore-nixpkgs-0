From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm: 11.1.2 -> 11.3.0
Date: Sun, 24 May 2026 11:55:44 +0000
Message-ID: <522531.c4528505958@nixpkgs.nixlore.dev>
In-Reply-To: <522531@nixpkgs.nixlore.dev>
References: <522531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522531#issuecomment-4528505958
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I just noticed that [pnpm 11.3.0](https://github.com/pnpm/pnpm/releases/tag/v11.3.0) was released. It actually adds a flag that helps us here:

> Added a new setting `trustLockfile`. When `true`, `pnpm install` skips the supply-chain verification pass that re-applies `minimumReleaseAge` / `trustPolicy='no-downgrade'` to every entry in the loaded lockfile. The install treats the lockfile as already-trusted — useful for closed-source projects where every commit comes from a trusted author. Defaults to `false`; verification stays on by default. Set in `pnpm-workspace.yaml`.

I'll take a look
