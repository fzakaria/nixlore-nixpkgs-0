From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS AMF context.c amf_context_final use after free
Date: Wed, 09 Sep 2026 23:10:07 +0000
Message-ID: <540324.c5609988182@nixpkgs.nixlore.dev>
In-Reply-To: <540324@nixpkgs.nixlore.dev>
References: <540324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540324#issuecomment-5609988182
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the ghsa:
> Impact: Low severity. Read occurs inside __run_exit_handlers (process already exiting); 1-byte read of freed memory; no remote exploitability. Local lifecycle-path only.

it's obviously a bug but it's not a real security concern, and there's no plan upstream to address it (this is part of a massive set of findings from fuzzing). not entirely sure what to do in this case
