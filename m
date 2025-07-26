From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't set -fno-omit-frame-pointer on s390/s390x
Date: Sat, 26 Jul 2025 10:49:27 +0000
Message-ID: <428446.c3121610825@nixpkgs.nixlore.dev>
In-Reply-To: <428446@nixpkgs.nixlore.dev>
References: <428446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428446#issuecomment-3121610825
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that there is two platforms where frame pointers should be excluded, do y'all think perhaps it would make sense to put this as a predicate in lib.systems? `isFramePointers`?

It's a somewhat subjective thing, rather than an actual fact about the platform, so I think it should stay out of lib.systems, especially since it would only be used in one place.
