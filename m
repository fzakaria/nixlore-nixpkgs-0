From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: disable zerocallusedregs on loongarch64/riscv64
Date: Mon, 08 Sep 2025 17:36:09 +0000
Message-ID: <441249.r3197471413@nixpkgs.nixlore.dev>
In-Reply-To: <441249@nixpkgs.nixlore.dev>
References: <441249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441249#pullrequestreview-3197471413
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, to detect whether something broke compilation with `enableAll` flag, we should add a `limine-full` package, just like `ventoy-full`. I'd recommend doing this in a separate commit.
