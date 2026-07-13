From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] pnpm_8, pnpm_9: mark insecure
Date: Mon, 13 Jul 2026 09:52:13 +0000
Message-ID: <536106.c4956672710@nixpkgs.nixlore.dev>
In-Reply-To: <536106@nixpkgs.nixlore.dev>
References: <536106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536106#issuecomment-4956672710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's sad that "Eval Summary" in CI on PRs doesn't respect `meta.knownVulnerabilities`.  On the other PR it does show: `removed 5167` so with 2 linux platforms we do get 10k.
