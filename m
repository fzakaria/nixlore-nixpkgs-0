From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forte: init at 1.1.0
Date: Wed, 02 Sep 2026 17:11:32 +0000
Message-ID: <559180.r5092790300@nixpkgs.nixlore.dev>
In-Reply-To: <559180@nixpkgs.nixlore.dev>
References: <559180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559180#pullrequestreview-5092790300
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The code looks fine to me but the aarch64-darwin build in nixpkgs-review fails with

panic: cannot load libmpv (tried [libmpv.dylib libmpv.2.dylib]): dlopen(libmpv.2.dylib, 0x000A): tried: 'libmpv.2.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OSlibmpv.2.dylib' (no such file), '/usr/lib/libmpv.2.dylib' (no such file, not in dyld cache), 'libmpv.2.dylib' (no such file)

Edit: the log link above is broken, you should be able to view it here https://github.com/gaelj/nixpkgs-review-gha/actions/runs/33658044684/job/100341489271
