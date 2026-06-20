From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl, jpegli: Fix file conflicts when installed together (proper split outputs)
Date: Sat, 20 Jun 2026 10:24:29 +0000
Message-ID: <533572.c4757339847@nixpkgs.nixlore.dev>
In-Reply-To: <533572@nixpkgs.nixlore.dev>
References: <533572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533572#issuecomment-4757339847
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I will just split lib and bin out, and then remove the benchmark thing.

@leiserfg Is that good though? That `benchmark_xl` tool seems to be useful at least or `libjxl`, e.g. [Ubuntu packages it](https://manpages.ubuntu.com/manpages/noble/man1/benchmark_xl.1.html). Would it be less useful for `jpegli`?

In any case, I think `jpegli` also needs the `dev` output for correctness as mentioned in the commit message.
