From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] invidious: patch CVE-2026-58447
Date: Sun, 19 Jul 2026 20:06:48 +0000
Message-ID: <543606.r4731401094@nixpkgs.nixlore.dev>
In-Reply-To: <543606@nixpkgs.nixlore.dev>
References: <543606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543606#pullrequestreview-4731401094
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified the exact backport head `a9855787eea2`:

- the stable patch ID matches source commit `4c54c8b8794c`
- `git range-diff` differs only by the expected cherry-pick provenance
- the parent matches the current `release-26.05` tip, and the pre-change Invidious package expression is byte-identical to the source PR base
- all applicable checks are green

This is a narrow security fix appropriate for Stable. LGTM.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
