From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnice: 0.1.23 -> 0.1.24
Date: Tue, 15 Sep 2026 15:06:11 +0000
Message-ID: <561344.r5211838479@nixpkgs.nixlore.dev>
In-Reply-To: <561344@nixpkgs.nixlore.dev>
References: <561344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561344#pullrequestreview-5211838479
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ty! Out of curiosity, i did try running the tests on `aarch64-darwin` (with allowed local networking), which expectedly broke:

```

Summary of Failures:

 3/42 libnice:test-bind                     FAIL            0.24s   killed by signal 6 SIGABRT
 9/42 libnice:test-bsd                      FAIL            0.26s   killed by signal 6 SIGABRT
11/42 libnice:test-address                  FAIL            0.22s   killed by signal 6 SIGABRT
24/42 libnice:test-fullmode-with-stun       FAIL           31.21s   exit status 1
42/42 libnice:test-gstreamer                FAIL           90.57s   exit status 3

Ok:                37  
Fail:              5
```

Full log (will be auto-deleted in a week or so): https://termbin.com/xq9j

Also built aarch64 and x86_64 linux successfully.
I started a build on musl, but that'll take a good while, so i'll not wait for that. Should it turn out tests are broken on that, we may need a follow-up, we'll see

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
