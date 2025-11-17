From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swift 5.10
Date: Mon, 17 Nov 2025 03:46:38 +0000
Message-ID: <462451.c3539837729@nixpkgs.nixlore.dev>
In-Reply-To: <462451@nixpkgs.nixlore.dev>
References: <462451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462451#issuecomment-3539837729
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apparently cannot edit the issue title, can you update it to say `Build failure: swift`?

I did see that linked PR. Unfortunately the patch was actually redundant because the version of LLVM that Swift uses already has that line in it.

The closest similar issue I could find online was https://github.com/android/ndk/issues/1161, which claims that it may have to do with the bundled SwiftGlibc module map. Unfortunately I have not had the time to dig into this.
