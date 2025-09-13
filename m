From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: unconditionally set _GNU_SOURCE
Date: Sat, 13 Sep 2025 11:06:59 +0000
Message-ID: <441527.c3288104456@nixpkgs.nixlore.dev>
In-Reply-To: <441527@nixpkgs.nixlore.dev>
References: <441527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441527#issuecomment-3288104456
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, their heuristic works on aarch64 (and x86_64). It does not work on riscv64, as I said.  Perhaps also worth noting that I have been testing native builds, not cross.
