From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2: mark broken because it will be removed
Date: Thu, 29 Oct 2026 11:39:51 +0000
Message-ID: <545066.c6495659210@nixpkgs.nixlore.dev>
In-Reply-To: <545066@nixpkgs.nixlore.dev>
References: <545066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545066#issuecomment-6495659210
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I used `meta.problems.broken` because that gives an evaluation error whereas `meta.problems.removal` only prints a warning and cannot be used in Nixpkgs due to CI issues.

Could you please elaborate the CI issues?
IIUC, PR #533376 is meant to allow Nixpkgs packages to use the `removal` problem.
If there are still issues, they need to be fixed.
