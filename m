From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] libsolv: 0.7.37 -> 0.7.39
Date: Wed, 22 Jul 2026 21:24:51 +0000
Message-ID: <544685.r4758900976@nixpkgs.nixlore.dev>
In-Reply-To: <544685@nixpkgs.nixlore.dev>
References: <544685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544685#pullrequestreview-4758900976
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Verified as an exact patch-equivalent cherry-pick of #543929 onto the current `release-26.05` tip. The pre- and post-change libsolv package expressions match the source PR. The exact backport head builds successfully on x86_64-linux, and all 113 upstream test cases pass.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)

Reviewed-by: geri1701 <geri1701@users.noreply.github.com>
