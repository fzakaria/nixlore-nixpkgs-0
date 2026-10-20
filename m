From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Build nodejs with --experimental-enable-pointer-compression
Date: Tue, 20 Oct 2026 05:49:28 +0000
Message-ID: <576252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576252
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See the [X post by Matteo Collina](https://x.com/matteocollina/status/2112213842415546576), the build option allows telling v8 to use 32 bit pointers and generally halves memory use.

The only time you can't use it is when using old V8 native addons.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576252
