From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Versioned `tclPackages`
Date: Tue, 07 Apr 2026 12:29:02 +0000
Message-ID: <507589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507589
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The stubs mechanism isn't enough to support a major upgrade (8.x -> 9.x), so we can't use `tclPackages` with `tcl-9_0` (eg. #507575).


We need `tcl8Packages` and `tcl9Packages`. It should be easy with the new package set. Most of the work is writing docs, testing, and marking packages as broken (previous attempt without any of that: #433414).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507589
