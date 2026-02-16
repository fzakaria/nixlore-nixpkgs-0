From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_opencode_1.1.14_=E2=86=92_1.1.53?=
Date: Mon, 16 Feb 2026 13:43:42 +0000
Message-ID: <490159.c3908575220@nixpkgs.nixlore.dev>
In-Reply-To: <490159@nixpkgs.nixlore.dev>
References: <490159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490159#issuecomment-3908575220
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lostmsu I tried to backport `opencode` to the most recent version. However, the backport isn't trivial, and building on the 25.11 branch fails for `darwin` targets. I had to also backport `cargo-tauri` and probably will also have to backport `bun` to make it work. Currently, I don't have the resources to debug this problem. I'd suggest you change to unstable for `opencode` (a general advise I'd give you for a fast moving package such as `opencode`).

However, I don't mind if you`d like to proceed when the backport.
