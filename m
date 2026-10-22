From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/OWNERS: add owners for Nix-dependent lib tests
Date: Thu, 22 Oct 2026 11:24:43 +0000
Message-ID: <577291.patch.189230ed3f8c@nixpkgs.nixlore.dev>
In-Reply-To: <577291@nixpkgs.nixlore.dev>
References: <577291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577291/commits/189230ed3f8c8017859b2689cf52c767008d7a2f
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lib-test harness and the tests that assert on the Nix implementation
have consequences on Lix's own CI. Make the Lix maintainers code owners
of them so that they are notified of changes, and add @xokdvium, who
asked to be notified as well.

This does not claim any "technical" ownership of these changes, it's
just a manner to be notified of these changes.

(cherry picked from commit 355f7e1e06e3e6bb25398a0a1e7f4155d9d600ea)
---
 ci/OWNERS | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 166c0f08c090..b7a31ce4b0e5 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -47,6 +47,9 @@
 /lib/options.nix            @infinisil @roberth @hsjobeki
 /lib/tests/modules.sh       @infinisil @roberth @hsjobeki
 /lib/tests/modules          @infinisil @roberth @hsjobeki
+## Libraries / Nix-implementation-dependent tests
+/lib/tests/release.nix       @NixOS/lix-maintainers @xokdvium
+/lib/tests/test-with-nix.nix @NixOS/lix-maintainers @xokdvium
 
 # Nixpkgs Internals
 /default.nix                                     @Ericson2314
