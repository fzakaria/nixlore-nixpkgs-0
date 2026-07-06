From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: add opt-in instruction counting using perf
Date: Mon, 06 Jul 2026 20:48:25 +0000
Message-ID: <538429.c4897479007@nixpkgs.nixlore.dev>
In-Reply-To: <538429@nixpkgs.nixlore.dev>
References: <538429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538429#issuecomment-4897479007
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Eval Summary of this PR itself demoes just how useless `cpu.time` is. As `countInstructions` is false by default, the evaluation speed should be unaffected by this. Yet we see:
https://github.com/user-attachments/assets/282076b0-5c39-4eca-95e3-323ecfaabad5
This is not a reliable metric.
