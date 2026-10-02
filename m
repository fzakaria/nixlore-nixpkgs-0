From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ejabberd:_26.07_=E2=86=92_26.09?=
Date: Fri, 02 Oct 2026 08:57:51 +0000
Message-ID: <568271.c5948633653@nixpkgs.nixlore.dev>
In-Reply-To: <568271@nixpkgs.nixlore.dev>
References: <568271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568271#issuecomment-5948633653
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Movim test is to assert it works in a real world scenario, tho I never bothered to test on `aarch64-linux` as all my reasonable-for-hosting-from machines are x86.

> Exception occurred during configuration processing. This is most likely due to faulty/incompatible validator in third-party code.

Is odd since it should be the same config code regardless platform. I’m not really interested in running this thru `binfmt` to debug. :|
