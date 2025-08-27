From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spidermonkey_91: drop
Date: Wed, 27 Aug 2025 16:16:07 +0000
Message-ID: <437382.c3228873801@nixpkgs.nixlore.dev>
In-Reply-To: <437382@nixpkgs.nixlore.dev>
References: <437382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437382#issuecomment-3228873801
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe I have fixed the darwin build issue reported at https://github.com/NixOS/nixpkgs/pull/437376#issuecomment-3226698427

Ugh, on darwin 140 now fails with

        > ERROR: SDK version "15.2" is too old. Please upgrade to at least 15.5. Try updating your system Xcode.

and 115 now fails with 

        > DEBUG: Executing: `/nix/store/k4mvgh65zn6xb4f6zs9kypz4lq8sgmk3-clang-wrapper-19.1.7/bin/clang -isysroot /nix/store/qvbwadc5f7akpzaf3psd41wjl5jq8333-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.sdk -mmacosx-version-min=11.3 -std=gnu99 -fuse-ld=lld -Wl,--version`
        > ERROR: Failed to find an adequate linker


[full logs](https://github.com/bobby285271/nixpkgs-test/actions/runs/17271900678/job/49018601540)
