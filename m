From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox
Date: Fri, 23 Oct 2026 12:15:45 +0000
Message-ID: <576185.r5628069221@nixpkgs.nixlore.dev>
In-Reply-To: <576185@nixpkgs.nixlore.dev>
References: <576185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576185#pullrequestreview-5628069221
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is a good start.

I'll separately backport the rules_cc patch ( https://github.com/NixOS/nixpkgs/blob/99f0fe13bba09ed48ef760e474b3f063695b574b/pkgs/by-name/ba/bazel_9/patches/rules_cc.patch ) to bazel_7 so that we can get this simplified.

(I have some other bazel changes in the pipeline, so will do that once that is settled)

Reviewed-by: hzeller <hzeller@users.noreply.github.com>
