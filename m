From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {crystal_1_14,crystal_1_15,crystal_1_16,crystal_1_17}: bump LLVM; crystal_1_11: drop
Date: Thu, 04 Sep 2025 00:53:39 +0000
Message-ID: <439928.c3251257752@nixpkgs.nixlore.dev>
In-Reply-To: <439928@nixpkgs.nixlore.dev>
References: <439928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439928#issuecomment-3251257752
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, thank you for the very quick patch!

I have cherry‐picked your update PR into this one and added the patch; let me know what you think. I verified the build on `x86_64-linux`. I’ve vendored the patch rather than using `fetchpatch`, as we avoid fetching patches from unmerged PRs as their links are not stable.
