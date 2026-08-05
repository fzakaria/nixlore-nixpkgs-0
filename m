From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/83] staging-next-26.05 iteration 4 - 2026-08-02
Date: Wed, 05 Aug 2026 15:24:26 +0000
Message-ID: <548333.c5193733617@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333#issuecomment-5193733617
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's not actually the backport part that's the problem, but the original commit: 86293d257ea2526d3ff57cf1e1cb2707d118b61f

Didn't pop in staging-next because it was merged directly to staging: https://github.com/NixOS/nixpkgs/pull/547031

Current best guess of cause is that the updated tpm2-tss is incompatible with the old pytss.
