From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] stremio-linux-shell: 1.2.0 -> 1.2.1
Date: Thu, 01 Oct 2026 14:11:31 +0000
Message-ID: <569002.r5380493963@nixpkgs.nixlore.dev>
In-Reply-To: <569002@nixpkgs.nixlore.dev>
References: <569002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569002#pullrequestreview-5380493963
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Change should be acceptable for the release
- Verified that the package builds on `x86_64-linux`
- I currently don't have a cached `webkitgtk_6_0` for `aarch64-linux`, but the stremio-linux-shell update should be simple enough to not break anything
- Verified that playing video works on `x86_64-linux`
- Verified that logging in and then playing video works on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
