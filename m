From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: fix missing <cstring> include with glibc 2.42
Date: Fri, 14 Aug 2026 04:53:35 +0000
Message-ID: <552211.rc3781203286@nixpkgs.nixlore.dev>
In-Reply-To: <552211.rc3777934379@nixpkgs.nixlore.dev>
References: <552211@nixpkgs.nixlore.dev> <552211.rc3777934379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552211#discussion_r3781203286
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ananicy-cpp/fix-cstring-include.patch b/pkgs/by-name/an/ananicy-cpp/fix-cstring-include.patch

Ah my bad, misread this, it doesn't need to be merged for fetchpatch to work. Swapping the local patch for fetchpatch pointing at the MR diff instead. If I push more commits to that branch the hash will need bumping, but should hold until then.
