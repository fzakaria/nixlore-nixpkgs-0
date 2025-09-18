From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_graalvm-ce:_24.0.2_=E2=86=92_25.0.0?=
Date: Thu, 18 Sep 2025 18:00:19 +0000
Message-ID: <444049.c3308843714@nixpkgs.nixlore.dev>
In-Reply-To: <444049@nixpkgs.nixlore.dev>
References: <444049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444049#issuecomment-3308843714
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushing again with `-H:+UnlockExperimentalVMOptions` and  `-H:-CheckToolchain` for the musl test case.

Note also that on the second `aarch64-linux` run of `nixpkgs-review` there were only 2 failures. It looks like 12 of 14 failures in the first run were "out of memory" failures and seem to be intermittent in my test VM.
