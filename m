From: "jemand771" <jemand771@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imgui: 1.91.4 -> 1.92.7
Date: Tue, 05 May 2026 11:53:33 +0000
Message-ID: <505089.c4378935860@nixpkgs.nixlore.dev>
In-Reply-To: <505089@nixpkgs.nixlore.dev>
References: <505089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505089#issuecomment-4378935860
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nim65s as far as I understand it, that only applies to `fetchpatch2`, not `fetchpatch`.
on that note, I'm not really sure when to use which one (the `2` seems to imply "newer" and "better", but it's used almost nowhere) - I can switch over (and add `full_index=1`), if there's a reason to
