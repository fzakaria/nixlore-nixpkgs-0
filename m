From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: disable more timing sensitive tests
Date: Wed, 04 Nov 2026 10:07:50 +0000
Message-ID: <582602.c6628086286@nixpkgs.nixlore.dev>
In-Reply-To: <582602@nixpkgs.nixlore.dev>
References: <582602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582602#issuecomment-6628086286
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building for aarch64-linux through QEMU on x86_64-linux this test appears to hang:
```
atuin-aarch64-linux> test db::sqlite::observe::driver::tests::concurrent_writers_no_loss has been running for over 60 seconds
```
It has been stuck there for over 30 minutes.
