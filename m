From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fluffychat broken on aarch64
Date: Sun, 26 Jul 2026 19:06:36 +0000
Message-ID: <545995.c5084956469@nixpkgs.nixlore.dev>
In-Reply-To: <545995@nixpkgs.nixlore.dev>
References: <545995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545995#issuecomment-5084956469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't investigated it in detail, but it looks like there is an issue here: https://github.com/rainyl/native_toolchain_cmake/blob/main/cmake/aarch64-linux-gnu.toolchain.cmake. Could either remove the `aarch64-linux-gnu-` prefix or add `aarch64-linux-gnu-gcc`/`g++` to `PATH`.
