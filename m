From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.audio: 2.0.11 -> 2.0.12
Date: Wed, 17 Jun 2026 22:14:51 +0000
Message-ID: <532752.r4520009483@nixpkgs.nixlore.dev>
In-Reply-To: <532752@nixpkgs.nixlore.dev>
References: <532752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532752#pullrequestreview-4520009483
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
Summary:

  PASS                              140
  FAIL                                0

See the file fntests.log for additional details.

2 (of 30) .m files have no tests.
```

Automated tests fail because they need access to the ALSA systems, which requires the nix user building the passthru test be part of the `audio` group. This will be difficult to do as a package test. We can write a system test for this, but that is not infrastructure I have time to build right now.

Approving this for now because on interactive user systems, the tests pass.

Reviewed-by: ravenjoad <ravenjoad@users.noreply.github.com>
