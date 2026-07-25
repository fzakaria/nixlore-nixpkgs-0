From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantun: init at 0.8.1
Date: Sat, 25 Jul 2026 16:49:49 +0000
Message-ID: <541123.c5079345572@nixpkgs.nixlore.dev>
In-Reply-To: <541123@nixpkgs.nixlore.dev>
References: <541123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541123#issuecomment-5079345572
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `Lint / treefmt` failure appears unrelated to this PR. It is caused by a flaky `markdown-code-runner` 0.5.1 test on the ARM runner, where a `BrokenPipe` race can make the test fail nondeterministically. This was fixed upstream in 0.5.2, but the treefmt CI pin still uses 0.5.1. I have therefore rerun the failed job.
