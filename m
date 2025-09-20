From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_25.11_=E2=80=93_Feature_Freeze_&_Release_Blockers?=
Date: Sat, 20 Sep 2025 18:14:16 +0000
Message-ID: <444721.c3315150555@nixpkgs.nixlore.dev>
In-Reply-To: <444721@nixpkgs.nixlore.dev>
References: <444721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444721#issuecomment-3315150555
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We’ve landed LLVM 21 and CMake 4 for the upcoming `staging-next`. Not clear to me yet whether we are going to try and do GCC 15. I don’t think we have any other planned significant breaking changes to the core build environment.

On the Darwin side, we expect to bump the minimum version and default SDK to macOS 14, update the source releases, and hopefully land Swift 5.10 as an interim bump while the Swift rework is being polished off for 26.05. We already switched to the system C++ library for the upcoming `staging-next`.
