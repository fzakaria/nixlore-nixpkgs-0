From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igprof: 5.9.18 -> 6.0.0
Date: Thu, 23 Jul 2026 12:18:32 +0000
Message-ID: <544783.r4763944565@nixpkgs.nixlore.dev>
In-Reply-To: <544783@nixpkgs.nixlore.dev>
References: <544783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544783#pullrequestreview-4763944565
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems this does indeed use pcre2 now: `Found PCRE2: /nix/store/zva95q4jh61f9i0cflab5d16wlck9ch5-pcre2-10.47/lib/libpcre2-8.so`

Thank you, built on `x86_64-linux` and `aarch64-linux`. I have no idea what `igprof` is or how to test it properly, but the changes look sane and the package maintainer already approved, so i'll go ahead and merge.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
