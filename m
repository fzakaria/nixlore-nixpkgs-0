From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ci/OWNERS: add owners for Nix-dependent lib tests
Date: Wed, 14 Oct 2026 22:53:19 +0000
Message-ID: <574183.patch.355f7e1e06e3@nixpkgs.nixlore.dev>
In-Reply-To: <574183@nixpkgs.nixlore.dev>
References: <574183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574183/commits/355f7e1e06e3e6bb25398a0a1e7f4155d9d600ea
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
---
 ci/OWNERS | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/ci/OWNERS b/ci/OWNERS
index 11bd668201ec..1f58be139fe1 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -48,6 +48,10 @@
 /lib/options.nix            @infinisil @roberth @hsjobeki @llakala
 /lib/tests/modules.sh       @infinisil @roberth @hsjobeki
 /lib/tests/modules          @infinisil @roberth @hsjobeki
+## Libraries / Nix-implementation-dependent tests
+/lib/tests/release.nix       @NixOS/lix-maintainers @xokdvium
+/lib/tests/test-with-nix.nix @NixOS/lix-maintainers @xokdvium
+/lib/tests/strings.sh        @NixOS/lix-maintainers @xokdvium
 
 # Nixpkgs Internals
 /default.nix                                     @Ericson2314
