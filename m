From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [backport release-26.05] oniux: 0.10.0 -> 0.14.0
Date: Sun, 25 Oct 2026 16:06:30 +0000
Message-ID: <578823.r5644062082@nixpkgs.nixlore.dev>
In-Reply-To: <578823@nixpkgs.nixlore.dev>
References: <578823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578823#pullrequestreview-5644062082
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86-64_linux.

I also agree with your /tmp assessment.
Besides, there is a command-line option that makes it possible to go back to the old behavior.
Alternatively, applying a revert patch wouldn't be super hard either but I don't think it is worth it.

Thanks for the fast backport!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578823`
Commit: `9183225863460a33944b2756f10b4273a40fdbd6`

---
### `x86_64-linux`

  ✅ 1 package built:

- oniux

Reviewed-by: cvengler <cvengler@users.noreply.github.com>
