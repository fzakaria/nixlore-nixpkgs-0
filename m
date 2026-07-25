From: "peigongdsd" <peigongdsd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantun: init at 0.8.1
Date: Sat, 25 Jul 2026 17:02:49 +0000
Message-ID: <541123.c5079390899@nixpkgs.nixlore.dev>
In-Reply-To: <541123@nixpkgs.nixlore.dev>
References: <541123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541123#issuecomment-5079390899
X-GitHub-Login: peigongdsd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> make the test fail nondeterministically. This was fixed upstream in 0.5.2, but the treefmt CI pin still uses 0.5.1. I have therefore rerun the failed job.

The bug was fixed upstream in https://github.com/drupol/markdown-code-runner/pull/20 and included in nixpkgs through the 0.5.2 update: https://github.com/NixOS/nixpkgs/pull/544780. The treefmt CI pin still appears to use 0.5.1.
