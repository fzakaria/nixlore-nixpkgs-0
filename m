From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Mon, 06 Oct 2025 14:47:12 +0000
Message-ID: <431477.c3372086126@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3372086126
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does `linuxHeaders` depend on the host platform's rsync, which in turn depends on the host platform's libc and C compiler toolchain again?

EDIT: when cross-compiling as checks (IIRC always expected to be platform-specific) should be turned off.
