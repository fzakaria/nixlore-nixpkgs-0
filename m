From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ananicy-cpp: fix missing <cstring> include with glibc 2.42
Date: Thu, 13 Aug 2026 09:40:26 +0000
Message-ID: <552211.c5278637584@nixpkgs.nixlore.dev>
In-Reply-To: <552211@nixpkgs.nixlore.dev>
References: <552211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552211#issuecomment-5278637584
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FriedrichAltheide updated the patch to include missing `<cstring>` and `<cstdint>` headers across all affected files (including `backtrace.cpp`, `cgroups.cpp`, `config.cpp`, `singleton_process.cpp`, `argument.cpp`, and `argument_parser.cpp`). Tested and verified builds with both `withBpf = true` and `withBpf = false`.
