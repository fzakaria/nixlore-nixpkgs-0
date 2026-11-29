From: "Marc55s" <Marc55s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cow: use `pname` instead of `name`
Date: Sun, 29 Nov 2026 16:57:05 +0000
Message-ID: <592050.r6103859626@nixpkgs.nixlore.dev>
In-Reply-To: <592050@nixpkgs.nixlore.dev>
References: <592050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592050#pullrequestreview-6103859626
X-GitHub-Login: Marc55s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reviewed with nixpkgs-review on x86_64-linux.

- Diff only replaces `name` with `pname`; `version` was already set and no other references to `name` remain in the file
- `cow.name` still evaluates to `cow-0.3`, same as before; `pname` is now set
- Built, and `cow -h` runs (didn't test beyond that, since the change only touches metadata)

No issues found.

Reviewed-by: Marc55s <Marc55s@users.noreply.github.com>
